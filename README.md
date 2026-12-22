# Recipe API - Go Starter

This is a Go starter kit for the [Recipe API](https://recipe-api.com). It includes a client library and example scripts to help you get started.

## Setup

You need Go 1.25 or later.

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/recipe-api/recipe-api-golang.git
    cd recipe-api-golang
    ```

2.  **Install dependencies:**
    ```bash
    go mod download
    ```

3.  **Configure API Key:**
    *   Copy `.env.example` to `.env`
    *   Get a free evaluation API key (no card) at [recipe-api.com/signup](https://recipe-api.com/signup)
    *   Add it to `.env`: `RECIPE_API_KEY=rapi_...`

## Usage

Run the example scripts to explore the API. Each successful call uses one request from your [plan's allowance](https://recipe-api.com/pricing):

*   **List dietary flags:**
    ```bash
    go run scripts/01-categories.go
    ```

*   **List cuisines:**
    ```bash
    go run scripts/02-cuisines.go
    ```

*   **Browse recipes:**
    ```bash
    go run scripts/03-browse.go
    go run scripts/03-browse.go --page=2
    ```

*   **Search recipes:**
    ```bash
    go run scripts/04-search.go --q="pasta"
    ```

*   **Filter recipes:**
    ```bash
    go run scripts/05-filter.go --cuisine="Italian" --difficulty="Easy"
    ```

*   **Get full recipe details:**
    ```bash
    go run scripts/06-recipe.go --id=<recipe_id>
    ```

*   **List ingredient categories:**
    ```bash
    go run scripts/07-ingredient-categories.go
    ```

*   **Search ingredients:**
    ```bash
    go run scripts/08-ingredients.go --q="chicken"
    go run scripts/08-ingredients.go --category="Vegetables"
    ```

## Project Structure

*   `pkg/client/client.go`: API client configuration and request handling
*   `pkg/types/types.go`: Struct definitions for API responses
*   `pkg/utils/utils.go`: Helper functions for formatting output
*   `scripts/`: Example scripts demonstrating various endpoints
