/*
========== CategoryController ==========

* categories api
No Category found
Category fetched successfully

* sub_categories api
No Sub-Category found
Category fetched successfully


========== EquipmentController ==========

* test_noti api
(no messages)

* equipment_list api
Data fetched successfully

* equipment_request_send api
The equipment field is required.
The equipment must be an array.
The equipment.*.equipment_id field is required.
The selected equipment.*.equipment_id is invalid.
The equipment.*.quantity field is required.
The equipment.*.quantity must be an integer.
The equipment.*.quantity must be at least 1.
Equipment request submitted successfully

* equipment_request_list api
Request list fetched successfully

* equipment_request_delete api
The unique id field is required.
The unique id must be a string.
Equipment request not found
Equipment request deleted successfully

* equipment_request_details api
The unique id field is required.
The selected unique id is invalid.
Equipment request not found
Request details fetched successfully

* get_equipment_request api
The unique id field is required.
The selected unique id is invalid.
Request not found
Request details fetched successfully

* update_equipment_request api
The unique id field is required.
The unique id must be a string.
The items field is required.
The items must be an array.
Request updated successfully

* equipment_request_list_old api
Request list fetched successfully


========== LoginController ==========

* register api
Email is required
User Already Exists
The name field is required.
The last name field is required.
The email field is required.
The email must be a valid email address.
The email has already been taken.
The phone no field is required.
The phone no must be a string.
The phone no must be between 8 and 13 characters.
The password field is required.
The confirm password field is required.
The confirm password and password must match.
The terms field is required.
The agree field is required.
Failed to send OTP email.
Registered Successfully

* verify_otp api
The email field is required.
The otp field is required.
Sorry, we couldn’t find that user.
Incorrect OTP
Registered Successfully

* resend_otp api
The user id field is required.
The selected user id is invalid.
Sorry, we couldn’t find that user.
Failed to send OTP email.
OTP resent successfully

* login api
The email field is required.
The password field is required.
Sorry, we couldn’t find that user.
Failed to send OTP email.
User OTP not verified. Please verify OTP first
Incorrect password
Login Successful

* forgot_password api
Email is required
Sorry, we couldn’t find that user.
Please check your email for your login details

* logout api
Logout Successfully

* change_password api
The old password field is required.
The old password must be a string.
The password field is required.
The confirm password field is required.
The confirm password and password must match.
Old password is incorrect
Password changed successfully

* delete_account api
Account Deleted Successfully

* register_old api
The email field is required.
User Already Exists
The name field is required.
The last name field is required.
The email must be a valid email address.
The email has already been taken.
The phone no field is required.
The phone no must be a string.
The phone no must be between 8 and 13 characters.
The password field is required.
The confirm password field is required.
The confirm password and password must match.
The terms field is required.
Failed to send OTP email.
Registered Successfully

* host_login api
The email field is required.
The password field is required.
Sorry, we couldn’t find that user.
Incorrect password
Login Successful


========== NewsController ==========

* news api
No data found
Data fetched successfully

* news_detail api
The news id field is required.
The selected news id is invalid.
No data found
Data fetched successfully


========== RequestController ==========

* assignUser api
The ids field is required.
This booking is already assigned.
Booking No. {booking_id} technician already occupied
Assistant assigned successfully!

* newrequests api
The type field is required.
The selected type is invalid.
please enter valid type
No data found
Data fetched successfully

* accept_booking api
The booking id field is required.
The selected booking id is invalid.
Booking not found
Booking already accepted
Booking accepted successfully

* requestdetail api
The booking id field is required.
The selected booking id is invalid.
No data found
Data fetched successfully

* waiverform api
The booking id field is required.
The selected booking id is invalid.
No data found
Data fetched successfully

* uploadimage api
The booking id field is required.
The images field is required.
The type field is required.
Images uploaded successfully

* remove_image api
The image id field is required.
Image remove successfully

* start_work api
The user id field is required.
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
The latitude field is required.
The longitude field is required.
Booking not found
Technician not assign
This booking has been cancelled.
Work already started
User location not found
Work start successfully
Users are not within 50000 meters

* end_work api
The user id field is required.
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
The latitude field is required.
The longitude field is required.
Booking not found
Technician not assign
Work not started
Work already ended
This booking has been cancelled.
User location not found
Work finish successfully
Users are not within 50 meters

* product_list api
The category id field is required.
The category id must be an integer.
The selected category id is invalid.
The offset must be an integer.
The offset must be at least 0.
The limit must be an integer.
The limit must be at least 1.
The limit may not be greater than 100.
No products found
Products fetched successfully

* product_details api
Product not found
Product fetched successfully

* technicianHostwiseGet api
The booking id field is required.
The selected booking id is invalid.
Booking not found
Technicians fetched successfully

* assignTechnician api
The booking id field is required.
The selected booking id is invalid.
The technician id field is required.
The selected technician id is invalid.
The note must be a string.
Booking not found
Technician assigned successfully

* all_product api
No products found
Products fetched successfully


========== CartController ==========

* addToCart api
The id field is required.
The id must be an integer.
The name field is required.
The name must be a string.
The price field is required.
The price must be a number.
The qty field is required.
The qty must be an integer.
The qty must be at least 1.
The image must be a string.
Item added to cart successfully

* removeCart api
The id field is required.
The id must be an integer.
Item removed successfully

* updateCart api
The id field is required.
The id must be an integer.
The selected id is invalid.
The qty field is required.
The qty must be an integer.
The qty must be at least 1.
No Cart Item found
Cart updated successfully

* clearCart api
Unauthorized access.
Cart cleared successfully!

* getCart api
Your cart is empty.
Cart fetched successfully.

* coupan_apply api
Invalid cart total.
No coupon applied.
Invalid coupon code.
Coupon Code Expired.
Coupon not valid. Minimum purchase required is $<amount>
This coupon is not valid at the moment.
Coupon applied successfully!

* intent_placeOrder api
Payment Intent created successfully!

* placeOrder api
The payment intent id field is required.
The payment intent id must be a string.
The status field is required.
The status must be a string.
Cart is empty
Order placed successfully!
Payment not successful.
Failed to send email.

* my_orders api
No orders found.
Orders fetched successfully.

* my_orders_details api
Order not found.
Order details fetched successfully.

* stripe_subscription_payment api
(no messages)

* test_api api
(no messages)

* redirecturl api
(no messages)

* stripe_subscription_payment_api api
No Plan found.

* thankYou api
Subscription record not found.

* cancel api
(no messages)

* packages_all api
Packages-Type fetched successfully.

* packages api
Packages fetched successfully.

* cancel_stripe_subscription_payment_api api
Subscription not found.
Stripe subscription ID missing.
Subscription canceled successfully.
Stripe error:

* subscription_list api
Subscription not found.
Subscriptions fetched successfully.

* delivery_charge api
Delivery Charge not found.
Delivery Charge fetched successfully.

* get_user_delivery_address api
Billing Details not found.
Delivery Charge fetched successfully.


========== ProfileController ==========

* profile api
Sorry, we couldn’t find that user.
Data fetched successfully

* edit_profile api
Sorry, we couldn’t find that user.
The name field is required.
The email field is required.
The email must be a valid email address.
The email has already been taken.
The phone no field is required.
Profile Updated Successfully
Profile update failed


========== bookingController ==========

* get_booking_form_data api
host id is required
Data fetched successfully

* get_available_slot api
host id is required
Date is required
Data fetched successfully

* book_now api
The host id field is required.
The host id must be an integer.
The selected host id is invalid.
The price field is required.
The price must be a number.
The tax percentage field is required.
The tax percentage must be a number.
The total price field is required.
The total price must be a number.
The pet type field is required.
The pet type must be an integer.
The selected pet type is invalid.
The city field is required.
The city must be an integer.
The selected city is invalid.
The date field is required.
The date is not a valid date.
The slot id field is required.
The slot id must be an integer.
The selected slot id is invalid.
Same date and time slot can't book
Booked successfully.

* edit_booking api
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
The host id field is required.
The host id must be an integer.
The selected host id is invalid.
The type field is required.
The type must be an integer.
The selected type is invalid.
The city field is required.
The city must be an integer.
The selected city is invalid.
The appointment date field is required.
The slot id field is required.
The slot id must be an integer.
The selected slot id is invalid.
Same date and time slot can't book
Booking not found
Editing not allowed: Technician has already been assigned to this booking.
Booking updated successfully

* store_agreement api
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
The your name field is required.
The your name must be a string.
The your name may not be greater than 255 characters.
The residence must be a string.
The residence may not be greater than 255 characters.
The phone field is required.
The phone must be a string.
The phone may not be greater than 20 characters.
The pet name must be a string.
The pet name may not be greater than 255 characters.
The age must be an integer.
The breed must be a string.
The breed may not be greater than 255 characters.
The health must be a string.
The email field is required.
The email must be a valid email address.
The agree field is required.
The agree field must be true or false.
The signature field is required.
Agreement stored successfully

* get_agreement_form_data api
Booking id is required
Data not found
Data fetched successfully

* pay_now api
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
The host id field is required.
The host id must be an integer.
The selected host id is invalid.
The amount field is required.
The amount must be a number.
The amount must be at least 1.
The payment method field is required.
The payment method must be a string.
The payment method may not be greater than 50 characters.
The transaction id field is required.
The transaction id must be a string.
Booking not found
Booking already fully paid
Payment successfully processed

* my_booking api
Bookings fetched successfully

* booking_details api
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
Booking not found
Booking details fetched successfully

* booking_info api
The booking id field is required.
The booking id must be an integer.
The selected booking id is invalid.
Booking not found
Booking details fetched successfully

* booking_agreement api
No data found
Data fetched successfully


========== HomeController ==========

* contactus api
The name field is required.
The email field is required.
The email must be a valid email address.
The phone field is required.
The phone must be a string.
The phone must be between 8 and 13 characters.
The message field is required.
Thank you, your message has been received and we will get in touch with you.

* aboutus api
No data found
Data fetched successfully

* termcondition api
No data found
Data fetched successfully

* privacyPolicy api
No data found
Data fetched successfully


========== LocationController ==========

* user_home_data api
The latitude field is required.
The longitude field is required.
Sorry, no Clinic found within 50 km
Clinic within 50 km fetched successfully

* save_location api
The address field is required.
The latitude field is required.
The longitude field is required.
Location submitted successfully


========== RatingController ==========

* rating api
The booking id field is required.
The host id field is required.
The rating field is required.
The comment field is required.
Rating submitted successfully

* get_rating api
The booking id field is required.
No data found
Rating submitted successfully
*/
