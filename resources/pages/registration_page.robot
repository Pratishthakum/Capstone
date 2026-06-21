*** Settings ***
Library     SeleniumLibrary
Resource    ../../variables/registration_locators.robot

*** Keywords ***
Register New User
    Wait Until Element Is Visible    ${register_link}
    Click Element    ${register_link}
    Page Should Contain Element    ${register_page_heading}

    Input Text    ${first_name_input}          Pratishtha
    Input Text    ${last_name_input}           Kumawat
    Input Text    ${address_input}             123 sector
    Input Text    ${city_input}                Jaipur
    Input Text    ${state_input}               Rajasthan
    Input Text    ${zip_code_input}            302039
    Input Text    ${phone_input}               9876543210
    Input Text    ${ssn_input}                 123456789
    Input Text    ${username_input}            Prati
    Input Text    ${password_input}            Pass@123
    Input Text    ${confirm_password_input}    Pass@123
    
    Wait Until Element Is Visible    ${register_button}
    Click Element    ${register_button}
