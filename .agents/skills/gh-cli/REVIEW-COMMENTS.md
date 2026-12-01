# Review comments and threads

Sources: [gh api manual](https://cli.github.com/manual/gh_api), [review comments REST API](https://docs.github.com/en/rest/pulls/comments), and [pull request GraphQL reference](https://docs.github.com/en/graphql/reference/pulls). Examples are for GitHub.com; set the correct host and repository explicitly for enterprise. Replace all placeholders. Read and verify before any write.

## Inspect before acting

```sh
gh pr view NUMBER -R OWNER/REPO --json url,title,headRefOid,baseRefOid
gh pr diff NUMBER -R OWNER/REPO
gh api --paginate 'repos/OWNER/REPO/pulls/NUMBER/comments?per_page=100'
gh api --paginate 'repos/OWNER/REPO/issues/NUMBER/comments?per_page=100'
gh api --paginate 'repos/OWNER/REPO/pulls/NUMBER/reviews?per_page=100'
```

The first comments endpoint contains inline review comments; issue comments are general conversation comments. Reviews are separate again. REST comment `id` is a numeric database ID; GraphQL thread `id` is a node ID. Do not substitute one for the other.

To list review threads, including resolution and outdated status, paginate the thread connection. This example returns up to 100 comments per thread; if `comments.pageInfo.hasNextPage` is true, fetch that thread's remaining comments using its cursor before claiming a complete conversation.

```sh
gh api graphql --paginate -f owner=OWNER -f repo=REPO -F number=NUMBER -f query='
query($owner:String!, $repo:String!, $number:Int!, $endCursor:String) {
  repository(owner:$owner, name:$repo) {
    pullRequest(number:$number) {
      reviewThreads(first:100, after:$endCursor) {
        nodes {
          id path line originalLine diffSide isResolved isOutdated
          comments(first:100) {
            nodes { id databaseId body url author { login } }
            pageInfo { hasNextPage endCursor }
          }
        }
        pageInfo { hasNextPage endCursor }
      }
    }
  }
}'
```

For a thread with more comments, query `node(id: $id) { ... on PullRequestReviewThread { comments(first: 100, after: $endCursor) { nodes { id databaseId body url author { login } } pageInfo { hasNextPage endCursor } } } }` with `--paginate`, `-f id=THREAD_NODE_ID`, and the cursor variable in the query.

## Reply to an existing review thread

The REST reply endpoint takes the numeric ID of an existing review comment in the thread, not a thread node ID:

```sh
gh api -X POST 'repos/OWNER/REPO/pulls/NUMBER/comments/COMMENT_ID/replies' \
  -F body=@reply.md
```

Alternatively use GraphQL with the **thread node ID**:

```sh
gh api graphql -f thread=THREAD_NODE_ID -F body=@reply.md -f query='
mutation($thread:ID!, $body:String!) {
  addPullRequestReviewThreadReply(input:{pullRequestReviewThreadId:$thread, body:$body}) {
    comment { id url }
  }
}'
```

Read the discussion and verify what changed before responding. A reply does not resolve the thread.

## Resolve or reopen a thread

Only resolve after the issue is actually addressed and resolution is requested or otherwise authorized. Use the thread node ID from the GraphQL listing, not a comment ID:

```sh
gh api graphql -f thread=THREAD_NODE_ID -f query='
mutation($thread:ID!) {
  resolveReviewThread(input:{threadId:$thread}) {
    thread { id isResolved }
  }
}'
```

To reopen, use `unresolveReviewThread` with the same input and return fields. Check the returned `isResolved`; permissions or repository policy can prevent either mutation.

## Create a file-line review comment

Inspect the current diff and obtain the current `headRefOid`. Pick the repository-relative path and an actual line in a displayed diff hunk. `RIGHT` is the new file, `LEFT` the old file (for deleted lines). Line numbers are file line numbers, not diff positions. If the head changes after inspection, refresh before posting.

```sh
gh api -X POST 'repos/OWNER/REPO/pulls/NUMBER/comments' \
  -F body=@comment.md \
  -f commit_id=HEAD_COMMIT_SHA \
  -f path='path/to/file' \
  -F line=42 \
  -f side=RIGHT
```

For a multi-line range, add `-F start_line=39 -f start_side=RIGHT`; `line` is the end. Use lines on the appropriate side of the diff and consult the REST reference for restrictions. GitHub may reject a location outside the diff or mark it outdated after subsequent pushes. A successful response contains `html_url`; share it. If a location is invalid, re-inspect rather than guessing or silently posting a general comment.
