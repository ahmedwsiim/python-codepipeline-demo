from flask import Flask

app = Flask(__name__)

@app.route("/")
def home():
    return """
    <h1>It works! 🎉</h1>
    <p>This Python app was deployed automatically via AWS CodePipeline + CodeDeploy.</p>
    <p>Version 1.0</p>
    """

if __name__ == "__main__":
    app.run(host="0.0.0.0", port=80)
