@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Loan Request Projection View'
@Metadata.allowExtensions: true
define root view entity ZC_LoanRequest
  provider contract transactional_query
  as projection on ZI_LoanRequest
{
  key LoanId,
  ApplicantName,
  LoanAmount,
  Currency,
  Status,
  CreatedBy,
  CreatedAt
}
