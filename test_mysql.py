import pymysql

try:
    conn = pymysql.connect(
        host="localhost",        # MySQL running on your PC
        user="root",             # default MySQL user
        password="Rutujs@21",    # your password
        database="movies"        # your database name
    )

    print("MySQL connected successfully!")

except Exception as e:
    print("Connection failed:", e)

finally:
    try:
        conn.close()
    except:
        pass
