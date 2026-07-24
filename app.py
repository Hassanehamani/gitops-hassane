from flask import Flask

app = Flask(__name__)

@app.route('/')
def hello():
    return "Bonjour, je suis Hassane BOUREIMA ! Ceci est mon application GitOps."

@app.route('/info')
def info():
    return "Cette application a été déployée via GitOps sur Kubernetes."

@app.route('/health')
def health():
    return "OK", 200

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
