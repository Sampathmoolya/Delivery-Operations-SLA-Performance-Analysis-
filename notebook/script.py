conn = psycopg2.connect(dbname= 'postgres', user= 'postgres', password= 'root', host= 'localhost', port='5432' )
conn.autocommit = True
cur = conn.cursor()
try:
    cur.execute('CREATE DATABASE blinkit_delivery')
    print('Database created')
except errors.DuplicateDataBase:
    print('Database already created, skipping creation')
    
cur.close()
conn.close()

engine = create_engine('postgresql+psycopg2://postgres:root@localhost:5432/blinkit_delivery')
orders_sql.to_sql('orders', con = engine, if_exists = 'replace', index =False)
