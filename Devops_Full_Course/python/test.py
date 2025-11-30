
apps = ["foundation-app","party-app", "complaint-app"]

for app in apps:
    print ("deploying applicaation", app)

servies= {
    "name":"security-svc",
    "replica":"3",
    "version":"2.1.0"
}

print("service is deploying in version", servies["version"])


with open("output.log", "w") as f:
    f.write(servies["name"])



for key, value in servies.items():
    print(key, "=",value)

with open("output.log" ,"a") as f:
    f.write("\nNew deployment is starting")

with open("output.log","r") as f:
    content = f.read()
    print(content)

with open("output.log" , "r") as f:
    for line in f:
        print(line.strip())



for k, v in servies.items():
    print(k,"=",v)