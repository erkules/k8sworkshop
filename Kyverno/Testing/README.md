# Install 

Easy peasy

~~~
kubectl krew install kyverno
~~~

or

~~~
curl -LO https://github.com/kyverno/kyverno/releases/download/v1.12.0/kyverno-cli_v1.12.0_linux_x86_64.tar.gz
tar -xvf kyverno-cli_v1.12.0_linux_x86_64.tar.gz
sudo cp kyverno /usr/local/bin/
~~~

# Testing Dry-Run 

~~~
kybectl kyverno apply ../podprioritysimple-cel.yaml --resource ../../Pods/pod.yaml 
~~~

~~~
kyverno apply ../podprioritysimple-cel.yaml --resource ../../Pods/pod.yaml 
~~~


# Testing

- Testdatei(en) schreiben
  - `kyverno-test.yaml`
- mit einer eigenen Policy checken
- pass/skip/fail/warn


```bash
kyverno test . 
```


