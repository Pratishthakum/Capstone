*** Variables ***
${transfer_funds_menu}          xpath=//a[text()='Transfer Funds']
${transfer_page_heading}        xpath=//div[@id="showForm"]//descendant::h1
${amount_input}                 id=amount
${from_account_dropdown}        id=fromAccountId
${to_account_dropdown}          id=toAccountId
${transfer_button}              xpath=//input[@value='Transfer']
${transfer_complete_heading}    xpath=//div[@id="showResult"]//child::h1
${amount_result}                id=amountResult