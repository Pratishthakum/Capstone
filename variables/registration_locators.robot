*** Variables ***
${register_link}              xpath=//a[normalize-space()='Register']
${register_page_heading}      xpath=//div[@id="rightPanel"]//descendant::h1
${first_name_input}           id=customer.firstName
${last_name_input}            id=customer.lastName
${address_input}              id=customer.address.street
${city_input}                 id=customer.address.city
${state_input}                id=customer.address.state
${zip_code_input}             id=customer.address.zipCode
${phone_input}                id=customer.phoneNumber
${ssn_input}                  id=customer.ssn
${username_input}             id=customer.username
${password_input}             id=customer.password
${confirm_password_input}     id=repeatedPassword
${register_button}            xpath=//input[@value='Register']
${welcome_heading}            xpath=//div[@id="rightPanel"]//child::h1
${account_created_message}    xpath=//div[@id="rightPanel"]//child::p
