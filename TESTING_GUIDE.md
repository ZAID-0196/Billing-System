# Testing Guide - Billing System

## Step 1: Setup the Application

### 1.1 Install Dependencies
```bash
cd /home/ror/AdnanProject/Project/BillingSystem
bundle install
```

### 1.2 Setup Database
```bash
# Create database, run migrations, and seed data
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
```

This will:
- Create all necessary tables
- Seed 5 sample products (P001, P002, P003, P004, P005)
- Seed shop denominations (500, 50, 20, 10, 5, 2, 1)

### 1.3 Start the Application

**Terminal 1 - Start Rails Server:**
```bash
bin/rails server
```
The server will start at `http://localhost:3000`

**Terminal 2 - Start Background Job Processor (for email sending):**
```bash
bin/rails solid_queue:start
```
Or alternatively:
```bash
bin/rails jobs:work
```

---

## Step 2: Test Product Management

### 2.1 View Products
1. Open browser: `http://localhost:3000`
2. Click "Manage Products" button (top right)
3. You should see 5 seeded products

### 2.2 Create a New Product
1. Click "New Product"
2. Fill in:
   - Name: "Test Product"
   - Product Code: "P006"
   - Available Stock: 100
   - Unit Price: 75.50
   - Tax Percentage: 12.0
3. Click "Create Product"
4. Verify it appears in the products list

### 2.3 Edit a Product
1. Click "Edit" next to any product
2. Change the stock or price
3. Click "Update Product"
4. Verify changes are saved

### 2.4 View Product Details
1. Click "Show" next to any product
2. Verify all details are displayed correctly

---

## Step 3: Test Billing System (Page 1)

### 3.1 Access Billing Page
1. Go to `http://localhost:3000` (root path)
2. You should see "Page 1" in top-left
3. "Billing Page" title should be centered

### 3.2 Test Customer Email Input
1. Enter a customer email: `customer@example.com`
2. Verify the field accepts the email

### 3.3 Test Dynamic Product Addition
1. You should see one row with "Product ID" and "Quantity" fields
2. Click "Add New" button
3. Verify a new row appears
4. Click "Add New" again - another row should appear
5. Fill in:
   - Row 1: Product ID = "P001", Quantity = 2
   - Row 2: Product ID = "P002", Quantity = 1
   - Row 3: Product ID = "P003", Quantity = 3

### 3.4 Test Denominations Section
1. Scroll to "Denominations" section
2. You should see: 500, 50, 20, 10, 5, 2, 1
3. Each should have a "Count" input field
4. Enter some counts (e.g., 500: 10, 50: 20, 20: 30, etc.)

### 3.5 Test Cash Paid Input
1. Scroll to "Cash paid by customer"
2. Enter amount: `3000.00`

### 3.6 Generate Bill
1. Click "Generate Bill" button (green)
2. You should be redirected to Page 2 (Bill Display)

---

## Step 4: Test Bill Display (Page 2)

### 4.1 Verify Page 2 Elements
1. Check "Page 2" appears in top-left
2. "Billing Page" title is centered
3. Customer Email shows: "Email Collected in the previous page"

### 4.2 Verify Bill Table
1. Check the table has 7 columns:
   - Product ID
   - Unit Price
   - Quantity
   - Purchase Price
   - Tax % for item
   - Tax payable for item
   - Total price of the item
2. Verify all your products are listed with correct values

### 4.3 Verify Calculations
Check the summary section (right-aligned):
- **Total price without tax**: Should be sum of (unit_price × quantity) for all items
- **Total tax payable**: Should be sum of all tax amounts
- **Net price**: Should be total_without_tax + total_tax
- **Rounded down value**: Should be floor of net price
- **Balance payable**: Should be paid_amount - rounded_net_price

### 4.4 Verify Balance Denominations
1. Check "Balance Denomination" section
2. Should show denominations like: 500: 1, 50: 2, etc.
3. The sum should equal the balance payable amount

### 4.5 Test Email (Check Background Jobs)
1. Check Terminal 2 (where solid_queue is running)
2. You should see job processing logs
3. Check `tmp/mail/` directory for email files:
   ```bash
   ls -la tmp/mail/
   ```
4. Open the latest email file to verify invoice content

---

## Step 5: Test Customer Purchase History

### 5.1 View Customer Purchases
1. From Page 2, click "View Customer Purchases"
2. Or navigate to: `http://localhost:3000/customers/customer@example.com`
3. You should see a list of all bills for that customer

### 5.2 View Bill Details
1. Click "View Details" on any bill
2. You should see the complete bill (Page 2 format)
3. Verify all items and calculations are correct

### 5.3 Test Multiple Purchases
1. Go back to billing page (`http://localhost:3000`)
2. Create another bill for the same customer
3. Use different products and amounts
4. Generate the bill
5. Go to customer purchases page
6. Verify both bills are listed

---

## Step 6: Test Edge Cases

### 6.1 Test Insufficient Stock
1. Create a bill with quantity > available stock
2. Try to generate bill
3. Should show error message

### 6.2 Test Invalid Product ID
1. Enter a non-existent Product ID (e.g., "P999")
2. Try to generate bill
3. Should show error message

### 6.3 Test Empty Products
1. Don't add any products
2. Try to generate bill
3. Should show validation error

### 6.4 Test Negative Balance
1. Enter cash paid amount less than the bill total
2. Generate bill
3. Balance should be negative (customer owes money)
4. No denominations should be calculated

### 6.5 Test Exact Payment
1. Enter cash paid exactly equal to rounded net price
2. Generate bill
3. Balance should be 0.00
4. No denominations should be shown

---

## Step 7: Verify Database

### 7.1 Check Products Table
```bash
bin/rails console
```
Then in console:
```ruby
Product.count  # Should show number of products
Product.all    # List all products
```

### 7.2 Check Bills Table
```ruby
Bill.count     # Should show number of bills
Bill.last      # View last bill
```

### 7.3 Check Bill Items
```ruby
BillItem.count # Should show total items across all bills
Bill.last.bill_items  # Items in last bill
```

### 7.4 Check Shop Denominations
```ruby
ShopDenomination.all  # Should show all denominations
# Note: Counts should decrease when bills are generated
```

### 7.5 Check Customer Bills
```ruby
Customer.find_by(email: "customer@example.com").bills
```

Exit console: `exit`

---

## Step 8: Test Email Functionality

### 8.1 Check Email Configuration
The app is configured to save emails to files in development:
- Location: `tmp/mail/`
- Files are named with timestamps

### 8.2 View Email Content
```bash
# List email files
ls -la tmp/mail/

# View latest email (replace with actual filename)
cat tmp/mail/*.html
```

### 8.3 Verify Email Content
Email should contain:
- Customer email
- Bill ID
- All items with details
- Summary calculations
- Balance denominations

---

## Quick Test Scenario

Here's a complete test scenario you can follow:

1. **Setup**: Run `bin/rails db:seed` to ensure products exist

2. **Create Bill**:
   - Go to `http://localhost:3000`
   - Email: `test@example.com`
   - Add products: P001 (qty: 2), P002 (qty: 1)
   - Denominations: 500 (10), 50 (20), 20 (30), 10 (40), 5 (50), 2 (100), 1 (200)
   - Cash paid: 500.00
   - Click "Generate Bill"

3. **Verify Page 2**:
   - Check all calculations
   - Check balance denominations
   - Verify table shows both products

4. **Check Email**:
   - Look in `tmp/mail/` for the invoice email

5. **View History**:
   - Click "View Customer Purchases"
   - Verify bill is listed
   - Click "View Details" to see bill again

6. **Create Another Bill**:
   - Go back to billing page
   - Use same email: `test@example.com`
   - Add different products
   - Generate bill
   - Check customer purchases page shows 2 bills

---

## Troubleshooting

### Server won't start
- Check if port 3000 is already in use
- Try: `bin/rails server -p 3001`

### Database errors
- Run: `bin/rails db:reset` (WARNING: This deletes all data)
- Then: `bin/rails db:migrate db:seed`

### Background jobs not working
- Make sure `bin/rails solid_queue:start` is running
- Check logs for errors

### Email not sending
- Check `tmp/mail/` directory exists
- Verify background job processor is running
- Check application logs

### Products not showing
- Run: `bin/rails db:seed`
- Or create products manually via the UI

---

## Expected Results Summary

✅ **Products**: Can create, view, edit products
✅ **Billing Page 1**: All fields work, dynamic product addition works
✅ **Billing Page 2**: All calculations correct, table displays properly
✅ **Balance Denominations**: Calculated correctly based on available shop denominations
✅ **Email**: Sent asynchronously, saved to `tmp/mail/`
✅ **Customer History**: Shows all purchases, can view details

All functionality should work as described in the task requirements!

