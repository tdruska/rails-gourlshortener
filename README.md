# URL Shortener

## Requirements

- [x] Submit an URL in a form on the homepage
- [x] URL is saved to the database
- [x] The URL can be viewed by accessing a Base62 encoded primary key ID (short code) of the URL at /v/:id
- [x] When visting the short code, a view is recorded so we can keep track of how many views per day a link gets
- [x] User should be able to copy the shortened URL to the clipboard
- [x] Total number of views should be saved to the URL record
- [x] User should be able to view a graph of the views over the past 2 weeks
- [x] User should be able to edit and delete an URL
- [x] Retrieve the title, description and opengraph image for the HTML document on the URL
  - [x] This should run as a background job
  - [x] If URL is edited, we should re-run the job
- [x] Paginate list of shortened URLs
