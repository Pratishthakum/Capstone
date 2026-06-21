
*** Variables ***
${accounts_overview_title}       xpath=//h1[normalize-space()='Accounts Overview']
${open_new_account_menu}         xpath=//a[text()='Open New Account']
${logout_menu}                   xpath=//a[text()='Log Out']


${open_account_title}            xpath=//h1[normalize-space()='Open New Account']
${account_type_dropdown}         id=type
${source_account_dropdown}       xpath=//select[@id='fromAccountId']
${open_new_account_button}       xpath=//input[@value='Open New Account']

${account_opened_title}          xpath=//div[@id="openAccountResult"]//child::h1
${congratulations_message}       xpath=(//div[@id="openAccountResult"]//p)[1]
${account_number}                id=newAccountId