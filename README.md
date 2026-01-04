# Billing System

A Rails application for managing billing, products, and customer purchases with automatic invoice generation and email delivery.


## Prerequisites

- Ruby 3.0 or higher
- Rails 8.1.1
- SQLite3 (included in Gemfile)

## Installation and Setup

1. **Install dependencies:**
   ```bash
   bundle install
   ```

2. **Setup the database:**
   ```bash
   bin/rails db:create
   bin/rails db:migrate
   bin/rails db:seed
   ```

3. **Start the Rails server:**
   ```bash
   bin/rails server
   ```

4. **Access the application:**
   - Open your browser and navigate to `http://localhost:3000`
   - The root path will take you to the billing page

## Configuration



## Usage

### Creating Products

1. Navigate to `/products` or click "Products" link
2. Click "New Product"
3. Fill in the product details:
   - Name
   - Product Code (unique identifier)
   - Available Stock
   - Unit Price
   - Tax Percentage
4. Click "Create Product"

### Creating a Bill

1. Go to the root path (`/`) - this is the billing page
2. Enter customer email
3. Add products to the bill:
   - Enter Product ID
   - Enter Quantity
   - Click "Add New" to add more products
4. Update shop denominations (available currency counts)
5. Enter the cash amount paid by customer
6. Click "Generate Bill"

The system will:
- Calculate all prices and taxes
- Round down the net price
- Calculate balance denominations
- Send invoice email to customer (asynchronously)
- Display the complete bill (Page 2)

### Viewing Customer Purchases

1. From the bill display page, click "View Customer Purchases"
2. Or navigate to `/customers/{email}` where `{email}` is the customer's email address
3. You'll see a list of all previous purchases
4. Click "View Details" on any purchase to see the full bill

## Assumptions and Design Decisions

1. **Customer Identification**: Customers are identified by email address. The same email will retrieve all purchases for that customer.

2. **Stock Management**: Product stock is automatically decremented when a bill is created. The system validates stock availability before creating a bill.

3. **Denominations**: 
   - Shop denominations represent available currency in the shop
   - When balance is calculated, shop denominations are updated (reduced)
   - Balance denominations are calculated using a greedy algorithm to minimize the number of notes/coins

4. **Rounding**: The net price is rounded down (floor) before calculating balance. This ensures the customer always receives the rounded-down amount.

5. **Email Delivery**: Emails are sent asynchronously using ActiveJob with SolidQueue to avoid blocking the request.

## License

This project is part of a test task implementation.
