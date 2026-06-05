# URL Shortener

## Requirements

* Submit an URL in a form on the homepage
* URL is saved to the database
* The URL can be viewed by accessing a Base62 encoded primary key ID (short code) of the URL at /v/:id
* When visting the short code, a view is recorded so we can keep track of how many views per day a link gets
* User should be able to copy the shortened URL to the clipboard
* Total number of views should be saved to the URL record
* User should be able to view a graph of the views over the past 2 weeks
* User should be able to edit and delete an URL
* Retrieve the title, description and opengraph image for the HTML document on the URL
  * This should run as a background job
  * If URL is edited, we should re-run the job
* Paginate list of shortened URLs
