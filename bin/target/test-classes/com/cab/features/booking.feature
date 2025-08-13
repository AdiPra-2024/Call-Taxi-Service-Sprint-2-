Feature: Booking Page Validation

@success
Scenario: Submit form with all valid data
	Given User launches the browser and opens the cab booking page
	When User fills the form with valid data:
	| Name     | Phone      | Email          | Trip | Cab   | CabType | Date       | Time  | Passenger | TripType    |
	| Sayantani  | 9876543210 | tani@test1.com  | long | Micro | AC      | 2025-07-29 | 10:30 | 4         | roundtrip   |
	And User clicks Book Now button
	Then Booking confirmation message "Your Booking has been Confirmed" should be displayed

@errordetected
Scenario: Submit form with missing name
	Given User launches the browser and opens the cab booking page
	When User fills the form with valid data:
	| Name | Phone      | Email         | Trip  | Cab  | CabType  | Date        | Time   | Passenger | TripType |
	|      | 9876543210 | tani@test1.com | local | Mini | AC       | 2025-08-25  | 09:30  | 5         | oneway   |
	And User clicks Book Now button
	Then Error message "Please enter the name" should be shown under Name field
	
@knownbug
Scenario: Submit form with invalid name format
	Given User launches the browser and opens the cab booking page
	When User fills the form with valid data:
	| Name  | Phone      | Email             | Trip  | Cab  | CabType     | Date       | Time  | Passenger | TripType |
	| 123   | 9876543210 | tani@test.com      | local | Mini | Non-Ac      | 2025-08-28 | 09:30 | 2         | oneway   |
	And User clicks Book Now button
	Then Error message "Please enter valid name" should be shown under Name field
	
@knownbug
Scenario: Submit form with invalid email format
	Given User launches the browser and opens the cab booking page
	When User fills the form with valid data:
	| Name  | Phone      | Email        | Trip  | Cab  | CabType     | Date       | Time  | Passenger | TripType |
	| Sri   | 9876543210 | testing.com  | local | Mini | Non-Ac      | 2025-08-28 | 09:30 | 2         | oneway |
	And User clicks Book Now button
	Then Error message "Please enter valid email" should be shown under Email field
	
	@knownbug
Scenario Outline: Submit form with invalid phone number format
  Given User launches the browser and opens the cab booking page
  When User fills the form with valid data:
    | Name  | Phone       | Email         | Trip  | Cab  | CabType | Date       | Time  | Passenger | TripType |
    | Sri   | <Phone>     | test@test.com | local | Mini | Non-Ac  | 2025-08-28 | 09:30 | 2         | oneway   |
  And User clicks Book Now button
  Then Error message "Please enter valid phone number" should be shown under Phone field

  Examples:
    | Phone       |
    | 987654321   |  # Less than 10 digits
    | 98765432101 |  # More than 10 digits
@errordetected
Scenario: Submit form with missing trip type
	Given User launches the browser and opens the cab booking page
	When User fills the form with valid data:
	| Name    | Phone      | Email             | Trip | Cab   | CabType | Date       | Time  | Passenger | TripType |
	| Krishna | 9876543210 | hrishna@test1.com |      | Micro | AC      | 2025-07-28 | 09:30 | 2         | oneway   |
	And User clicks Book Now button
	Then Error message "Please Select the Trip" should be shown under Trip selection
@errordetected
Scenario: Submit form with missing number of passengers
	Given User launches the browser and opens the cab booking page
	When User fills the form with valid data:
	| Name | Phone      | Email          | Trip  | Cab  | CabType | Date       | Time  | Passenger | TripType |
	| Atul | 9876543210 | atul@test1.com | long  | Mini | AC      | 2025-07-28 | 10:30 |           | oneway   |
	And User clicks Book Now button
	Then Error message "Please Select the number of passengers" should be shown under Passenger count

@exceldata
Scenario: Booking with row 0 from Excel data
	Given User reads booking data from Excel sheet "BookingData" and row 0
	When User fills the form using Excel data
	And User clicks Book Now button
	Then Email error message "Please enter the email" should be displayed
	
@exceldata
Scenario: Booking with row 1 from Excel data
	Given User reads booking data from Excel sheet "BookingData" and row 1
	When User fills the form using Excel data
	And User clicks Book Now button
	Then Booking confirmation message "Your Booking has been Confirmed" should be displayed
	
#	@exceldata
#Scenario: Booking with row 2 from Excel data
#	Given User reads booking data from Excel sheet "BookingData" and row 2
#	When User fills the form using Excel data
#	And User clicks Book Now button
#	Then Booking confirmation message "Please Select the number of passengers" should be displayed