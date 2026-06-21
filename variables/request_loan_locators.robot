*** Variables ***
${request_loan_menu}            xpath=//li//child::a[text()="Request Loan"]
${request_loan_heading}         xpath=//div[@id="requestLoanForm"]//child::h1
${loan_amount_input}            id=amount
${down_payment_input}           id=downPayment
${apply_now_button}             xpath=//input[@value='Apply Now']
${loan_processed_heading}       xpath=//div[@id="requestLoanResult"]//child::h1
${new_loan_account_id}          id=newAccountId
${loan_result_title}           xpath=//div[@id="requestLoanResult"]//child::h1