*** Settings ***
Library  RequestsLibrary
Library  Collections
Library  ../../config/environment.py

*** Variables ***
${API_SESSION}  parabank
${ENV}  qa

*** Keywords ***
Load Api Environment
    Load Env    ${ENV}
    ${api_url}  Get Env    api_url
    ${username}  Get Env    username
    ${password}  Get Env    password

    Set Global Variable    ${API_URL}  ${api_url}
    Set Global Variable    ${USERNAME}  ${username}
    Set Global Variable    ${PASSWORD}  ${password}

Create API Session
    [Documentation]  opens the browser
    ${headers}=  Create Dictionary
    ...  Accept=application/json
    Create Session    ${API_SESSION}    ${API_URL}  verify=false  headers=${headers}


Validate Status Code
    [Arguments]  ${response}  ${expected}
    Should Be Equal As Integers    ${response.status_code}    ${expected}


Create Account Via API
    [Arguments]    ${customer_id}    ${account_type}    ${from_account_id}
    ${payload}=    Create Dictionary
    ...    customerId=${customer_id}
    ...    newAccountType=${account_type}
    ...    fromAccountId=${from_account_id}

    ${response}=  Post On Session  ${API_SESSION}  /createAccount  params=${payload}
    ${body}=  Set Variable  ${response.text}
     Log To Console    ${body}
     Log To Console    ${response}
     ${account_number}=  Get From Dictionary  ${body}  id
     Should Be Equal As Integers    ${response.status_code}    200
     RETURN  ${account_number}

Transfer Funds Via API
    [Arguments]    ${from_account_id}    ${to_account_id}    ${amount}
    ${payload}=    Create Dictionary
    ...    fromAccountId=${from_account_id}
    ...    toAccountId=${to_account_id}
    ...    amount=${amount}
    ${response}=    POST On Session    ${API_SESSION}    /transfer    params=${payload}
    Validate Status Code    ${response}    200


Clean DB
    ${headers}=  Create Dictionary
    ...  Accept=application/json
    Create Session    ${API_SESSION}    https://parabank.parasoft.com/parabank/services/bank/  headers=${headers}  verify=false
    POST On Session  ${API_SESSION}  /cleanDB


Validate Response Time
    [Arguments]    ${response}    ${max_ms}=2000

    ${response_time}=    Evaluate
    ...    int($response.elapsed.total_seconds() * 1000)

    Log To Console
    ...    Response Time: ${response_time} ms

    ${valid}=   Run Keyword And Return Status  Should Be True  ${response_time} < ${max_ms}

    IF    ${valid}
        Log    ${response_time}
    ELSE
        Fail
    END









