# Test Design

## Key features
Sauce Demo is a demo online shop. A user logs in, adds products to the cart,
enters customer information and completes the order. I treated it like a real
shop and chose the tests by asking: what would hurt the customer or the
business most if it broke?

## Risks and tests
**TC1 – Complete a purchase.** If this fails, the shop cannot sell anything.
The user logs in, adds three products and completes the order. The test also
checks the cart, that subtotal + tax = total, and the confirmation.

**TC2 – Locked out user.** A blocked user must not get in. The test checks the
error message and that no products are visible.

**TC3 – Access without login.** Someone could skip the login by typing the
product page URL. The test checks that the site blocks this.

**TC4 – Remove from cart.** Customers must be able to change their mind and not
pay for a removed product. The test checks that the removed product is gone,
the other one stays and the cart count goes down.

**TC5 – Missing customer information.** An order without customer details could
not be delivered. The test leaves first name, last name and postal code empty
one at a time and checks that checkout does not continue.

## Design decisions
- TC1 covers valid login and adding to cart, so they have no separate tests.
- Each test starts in a new browser session and does not depend on the others.
- Locators use `data-test` attributes, which do not depend on styling.
- Explicit waits are used instead of fixed sleeps.
- Each page has its own keyword file, so a UI change is fixed in one place.

## Out of scope
Product sorting, comparing item prices with the subtotal, other browsers,
mobile layouts and performance. Sorting would be my next test.