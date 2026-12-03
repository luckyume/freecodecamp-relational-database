#! /bin/bash
# Salon appointment scheduler: pick a service, give a phone number
# (new customers also give their name), then book a time.

PSQL="psql --username=freecodecamp --dbname=salon --tuples-only --no-align -c"

echo -e "\n~~~~~ SALON APPOINTMENTS ~~~~~\n"
echo "Welcome! Which service would you like to book?"

# services are loaded once; the list is shown again after an invalid choice
SERVICES=$($PSQL "SELECT service_id, name FROM services ORDER BY service_id")

LIST_SERVICES() {
  echo "$SERVICES" | while IFS="|" read SERVICE_ID NAME
  do
    echo "$SERVICE_ID) $NAME"
  done
}

LIST_SERVICES
SERVICE_NAME=""
while [[ -z $SERVICE_NAME ]]
do
  read SERVICE_ID_SELECTED || exit 1
  if [[ $SERVICE_ID_SELECTED =~ ^[0-9]+$ ]]
  then
    SERVICE_NAME=$($PSQL "SELECT name FROM services WHERE service_id = $SERVICE_ID_SELECTED")
  fi
  if [[ -z $SERVICE_NAME ]]
  then
    echo -e "\nI could not find that service. What would you like today?"
    LIST_SERVICES
  fi
done

echo -e "\nWhat's your phone number?"
read CUSTOMER_PHONE
# double any single quote so the input is safe inside SQL strings
PHONE_SQL=${CUSTOMER_PHONE//\'/\'\'}
CUSTOMER_NAME=$($PSQL "SELECT name FROM customers WHERE phone = '$PHONE_SQL'")

# unknown phone number: ask for the name and add the customer
if [[ -z $CUSTOMER_NAME ]]
then
  echo -e "\nI don't have a record for that phone number, what's your name?"
  read CUSTOMER_NAME
  NAME_SQL=${CUSTOMER_NAME//\'/\'\'}
  INSERT_CUSTOMER_RESULT=$($PSQL "INSERT INTO customers(phone, name) VALUES('$PHONE_SQL', '$NAME_SQL')")
fi

echo -e "\nWhat time would you like your $SERVICE_NAME, $CUSTOMER_NAME?"
read SERVICE_TIME
TIME_SQL=${SERVICE_TIME//\'/\'\'}

# the customer_id is looked up by phone number inside the insert
INSERT_APPOINTMENT_RESULT=$($PSQL "INSERT INTO appointments(customer_id, service_id, time) SELECT customer_id, $SERVICE_ID_SELECTED, '$TIME_SQL' FROM customers WHERE phone = '$PHONE_SQL'")

if [[ $INSERT_APPOINTMENT_RESULT == "INSERT 0 1" ]]
then
  echo -e "\nI have put you down for a $SERVICE_NAME at $SERVICE_TIME, $CUSTOMER_NAME."
else
  echo -e "\nSorry, that appointment could not be saved. Please try again."
fi
