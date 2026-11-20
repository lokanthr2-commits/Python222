class InvalidSalaryError(Exception):
    pass

class InvalidAgeError(Exception):
    pass

def calculate_salary(salary):
        if salary<=0:
            raise InvalidSalaryError("salary must be greater then zero")
        print("Employee salary", salary)

try:
 calculate_salary(-5000)
except InvalidSalaryError as error:
 print("Error:", error)
