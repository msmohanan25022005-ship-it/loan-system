@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Loan Request Interface View'
define root view entity ZI_LoanRequest
  as select from zloan_req
{
  key loan_id as LoanId,
  applicant_name as ApplicantName,
  
  @Semantics.amount.currencyCode: 'Currency'
  loan_amount as LoanAmount,
  currency as Currency,
  
  status as Status,
  
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt
}
