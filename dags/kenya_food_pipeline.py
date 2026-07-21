from datetime import datetime, timedelta
from airflow import DAG
from airflow.operators.bash import BashOperator

default_args = {
    'owner': 'data_engineer',
    'depends_on_past': False,
    'start_date': datetime(2026, 1, 1),
    'email_on_failure': False,
    'retries': 1,
    'retry_delay': timedelta(minutes=5),
}

with DAG(
    'kenya_food_analytics_pipeline',
    default_args=default_args,
    description='Automated pipeline for dbt transformation and data testing',
    schedule_interval='@monthly',
    catchup=False,
) as dag:

    # Run dbt models
    dbt_run = BashOperator(
    task_id='dbt_run',
    bash_command='cd /opt/airflow/kenya_food_analytics && dbt run', 
)

    # Run dbt data validation tests
    dbt_test = BashOperator(
        task_id='dbt_test',
        bash_command='cd /opt/airflow/kenya_food_analytics && dbt test',
    )

    dbt_run >> dbt_test