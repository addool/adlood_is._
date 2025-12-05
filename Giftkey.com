# requires: pip install requests
import requests

username = "octocat"  # ضع اسم مستخدم عام على GitHub
url = f"https://api.github.com/users/{username}"

resp = requests.get(url, headers={"Accept":"application/vnd.github.v3+json"})
if resp.status_code == 200:
    data = resp.json()
    print("اسم العرض:", data.get("name"))
    print("الوصف:", data.get("bio"))
    print("الموقع:", data.get("location"))
    print("عدد المستودعات العامة:", data.get("public_repos"))
else:
    print("فشل في جلب البيانات:", resp.status_code)
