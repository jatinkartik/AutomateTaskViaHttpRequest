from flask import Flask, request, Response
import subprocess

app = Flask(__name__)

USERNAME = 'jatin'
PASSWORD = 'mysecretpassword'
SECRET_KEY = 'MyUltraSecretKey'  # Optional, for extra safety

def check_auth(username, password):
    return username == USERNAME and password == PASSWORD

def authenticate():
    return Response('Authentication required', 401, {'WWW-Authenticate': 'Basic realm="Login Required"'})

@app.route('/trigger', methods=['GET', 'POST'])
def trigger():
    auth = request.authorization
    if not auth or not check_auth(auth.username, auth.password):
        return authenticate()

    if request.args.get('key') != SECRET_KEY:
        return 'Invalid key', 403

    # Run your script here
    subprocess.call(["/bin/bash", "/home/JatinPersonal/automate/hi.sh"])
    return 'Script executed', 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8000, ssl_context=('cert.pem', 'key.pem'))
