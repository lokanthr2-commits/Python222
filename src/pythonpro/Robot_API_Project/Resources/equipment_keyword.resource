*** Settings ***
Library     RequestsLibrary
 
*** Variables ***
${BASE_URL}     http://127.0.0.1:5010

*** Keywords ***
Create API Session
    Create session  Equipment_API       ${Base_URL}
Get All Equipment
    [Arguments]     ${expected_status}
    ${response}=        GET on Session      Equipment_API       /api/equipment      expected_status=${expected_status}
    RETURN      ${response}
Get Equipment by id
    [Arguments]         ${equipment_id}     ${expected_status}
    ${response}=        GET on Session      Equipment_API       /api/equipment/${equipment_id}      expected_status=${expected_status}
    RETURN      ${response}