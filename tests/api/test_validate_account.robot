*** Settings ***
Resource  ../../resources/keywords/api_keywords.robot
Resource  ../../variables/api_variables.robot
Library    RequestsLibrary
Library    Collections

Suite Setup  Load Api Environment
Test Setup  Create API Session

*** Test Cases ***
TC-API-09 Verify Account Fields and Data Types
    [Tags]  API  Regression  Validation
    Clean DB
    ${response}=  GET On Session  ${API_SESSION}  /customers/12212/accounts
    ${body}=  Set Variable  ${response.json()}
    Validate Status Code    ${response}    200

    FOR  ${account}  IN  @{body}
        ${id}=  Get From Dictionary    ${account}    id
        ${customer_id}=  Get From Dictionary    ${account}    customerId
        ${type}=  Get From Dictionary    ${account}    type
        ${balance}=  Get From Dictionary    ${account}    balance

       Log To Console    ${account}
       Should Be True    ${id}>0
       Should Be True    ${customer_id}>0
       Should Contain    ['CHECKING','SAVINGS','LOAN']    ${type}
       Should Be True    isinstance(${balance},(int,float))

    END