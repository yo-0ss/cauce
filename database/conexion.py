import pymysql

def get_connection():
    return pymysql.connect(
        host="localhost",
        user="TU_USUARIO",
        password="TU_CONTRASEÑA",
        database="cauce",
        cursorclass=pymysql.cursors.DictCursor
    )