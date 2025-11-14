
# Step 1 — Verify Xdebug Using phpinfo()
(All verification is done through the phpinfo screen in Drupal)


---

## 1.1 — Open phpinfo() in Drupal
Run **in your browser**:

```

/admin/reports/status/php

```

This opens Drupal’s built-in **phpinfo()** page.

* [ ] Check that it does.
---

## 1.2 — Verify PHP Version
In the top section of phpinfo():

- Look for `PHP Version => 8.3.x`
- example: `Configuration File (php.ini) | Path	/etc/php/8.3/fpm`

* [ ] Confirm, and no errors or warnings
---

## 1.3 — Verify Xdebug Is Loaded
* Scroll to the alphabetical module list.
* copy the table as displayed below.

<table>
<tbody><tr class="h"><th>Directive</th><th>Local Value</th><th>Master Value</th></tr>
<tr><td class="e">xdebug.auto_trace</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.cli_color</td><td class="v">0</td><td class="v">0</td></tr>
<tr><td class="e">xdebug.client_discovery_header</td><td class="v">HTTP_X_FORWARDED_FOR,REMOTE_ADDR</td><td class="v">HTTP_X_FORWARDED_FOR,REMOTE_ADDR</td></tr>
<tr><td class="e">xdebug.client_host</td><td class="v">xdebug://gateway</td><td class="v">xdebug://gateway</td></tr>
<tr><td class="e">xdebug.client_port</td><td class="v">30001</td><td class="v">30001</td></tr>
<tr><td class="e">xdebug.cloud_id</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.collect_assignments</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.collect_includes</td><td class="v">(setting removed in Xdebug 3)</td><td class="v">(setting removed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.collect_params</td><td class="v">On</td><td class="v">On</td></tr>
<tr><td class="e">xdebug.collect_return</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.collect_vars</td><td class="v">(setting removed in Xdebug 3)</td><td class="v">(setting removed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.connect_timeout_ms</td><td class="v">5000</td><td class="v">5000</td></tr>
<tr><td class="e">xdebug.control_socket</td><td class="v">time: 25ms</td><td class="v">time: 25ms</td></tr>
<tr><td class="e">xdebug.coverage_enable</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.default_enable</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.discover_client_host</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.dump.COOKIE</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.ENV</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.FILES</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.GET</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.POST</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.REQUEST</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.SERVER</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump.SESSION</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.dump_globals</td><td class="v">On</td><td class="v">On</td></tr>
<tr><td class="e">xdebug.dump_once</td><td class="v">On</td><td class="v">On</td></tr>
<tr><td class="e">xdebug.dump_undefined</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.file_link_format</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.filename_format</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.force_display_errors</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.force_error_reporting</td><td class="v">0</td><td class="v">0</td></tr>
<tr><td class="e">xdebug.gc_stats_enable</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.gc_stats_output_dir</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.gc_stats_output_name</td><td class="v">gcstats.%p</td><td class="v">gcstats.%p</td></tr>
<tr><td class="e">xdebug.halt_level</td><td class="v">0</td><td class="v">0</td></tr>
<tr><td class="e">xdebug.idekey</td><td class="v">PHPSTORM</td><td class="v">PHPSTORM</td></tr>
<tr><td class="e">xdebug.log</td><td class="v">/tmp/xdebug.log</td><td class="v">/tmp/xdebug.log</td></tr>
<tr><td class="e">xdebug.log_level</td><td class="v">7</td><td class="v">7</td></tr>
<tr><td class="e">xdebug.max_nesting_level</td><td class="v">512</td><td class="v">512</td></tr>
<tr><td class="e">xdebug.max_stack_frames</td><td class="v">-1</td><td class="v">-1</td></tr>
<tr><td class="e">xdebug.mode</td><td class="v">debug,develop</td><td class="v">debug,develop</td></tr>
<tr><td class="e">xdebug.output_dir</td><td class="v">/tmp</td><td class="v">/tmp</td></tr>
<tr><td class="e">xdebug.overload_var_dump</td><td class="v">(setting removed in Xdebug 3)</td><td class="v">(setting removed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.profiler_append</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.profiler_enable</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.profiler_enable_trigger</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.profiler_enable_trigger_value</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.profiler_output_dir</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.profiler_output_name</td><td class="v">cachegrind.out.%p</td><td class="v">cachegrind.out.%p</td></tr>
<tr><td class="e">xdebug.remote_autostart</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_connect_back</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_enable</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_host</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_log</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_log_level</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_mode</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_port</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.remote_timeout</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.scream</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.show_error_trace</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.show_exception_trace</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.show_local_vars</td><td class="v">Off</td><td class="v">Off</td></tr>
<tr><td class="e">xdebug.show_mem_delta</td><td class="v">(setting removed in Xdebug 3)</td><td class="v">(setting removed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.start_upon_error</td><td class="v">default</td><td class="v">default</td></tr>
<tr><td class="e">xdebug.start_with_request</td><td class="v">trigger</td><td class="v">trigger</td></tr>
<tr><td class="e">xdebug.trace_enable_trigger</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.trace_enable_trigger_value</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.trace_format</td><td class="v">0</td><td class="v">0</td></tr>
<tr><td class="e">xdebug.trace_options</td><td class="v">0</td><td class="v">0</td></tr>
<tr><td class="e">xdebug.trace_output_dir</td><td class="v">(setting renamed in Xdebug 3)</td><td class="v">(setting renamed in Xdebug 3)</td></tr>
<tr><td class="e">xdebug.trace_output_name</td><td class="v">trace.%c</td><td class="v">trace.%c</td></tr>
<tr><td class="e">xdebug.trigger_value</td><td class="v"><i>no value</i></td><td class="v"><i>no value</i></td></tr>
<tr><td class="e">xdebug.use_compression</td><td class="v">1</td><td class="v">1</td></tr>
<tr><td class="e">xdebug.var_display_max_children</td><td class="v">128</td><td class="v">128</td></tr>
<tr><td class="e">xdebug.var_display_max_data</td><td class="v">512</td><td class="v">512</td></tr>
<tr><td class="e">xdebug.var_display_max_depth</td><td class="v">3</td><td class="v">3</td></tr>
</tbody></table>


Find the section titled:

```

xdebug

```

Verify:

- **Xdebug support: enabled**
- **Version 3.x.x**
- example `Version	3.4.5`
- No fatal errors

* [ ] Check

---

## 1.4 — Verify Xdebug Mode
Inside the xdebug section, confirm:

```

xdebug.mode => debug,develop

```

This ensures debugging is possible.
* example: `xdebug.mode	debug,develop	debug,develop`


* [ ] Check
---

## 1.5 — Verify Client Connection Settings
Still in the xdebug section, verify **both values** match:

```

xdebug.client_host => host.docker.internal
xdebug.client_port => 9003

```

```
xdebug.client_host   xdebug://gateway	xdebug://gateway
xdebug.client_port   30001	        30001
```

---

## 1.6 — Verify Starting Condition
Check:

```

xdebug.start_with_request => trigger

```

This is correct if you use the browser extension.

---

## 1.7 — Check Logging
Verify:

```

xdebug.log => /tmp/xdebug.log

```

Also check the status report for warnings like:

```

File '/tmp/xdebug.log' could not be opened.

```

If you see this warning → log file permissions must be fixed.

---

## 1.8 — Verify IDE Key
Check:

```

xdebug.idekey => PHPSTORM

```

This must match the Chrome extension & PhpStorm settings.

---

## 1.9 — Verify No Wrong Settings
Confirm **none** of these appear:

- `xdebug.client_host => xdebug://gateway`
- `xdebug.client_port => 30001`
- any deprecated settings
- unexpected accidental values (like IPv6 internal addresses)

---

# Part 1 continued

Scroll to the **first block of phpinfo() output**, and look for the section:

### 🟦 “Loaded Configuration File”
```

Loaded Configuration File => /etc/php/8.3/fpm/php.ini

```

This tells you the *primary* php.ini.

---

### 🟩 “Scan this dir for additional .ini files”
```

Scan this dir for additional .ini files => /etc/php/8.3/fpm/conf.d

```

PHP loads all `.ini` files inside this directory.

---

### 🟧 “Additional .ini files parsed”
This is the most important part.
You will see a list like:

```

/etc/php/8.3/fpm/conf.d/10-mysql.ini
/etc/php/8.3/fpm/conf.d/20-xdebug.ini   <-- THIS IS THE FILE YOU EDIT
/etc/php/8.3/fpm/conf.d/20-opcache.ini

```

The file that contains Xdebug settings will be clearly visible here.

---

### 🟥 Verify the File Name
The file you must edit is:
* `/etc/php/8.3/mods-available/xdebug.ini`
- That contains the Xdebug entries when opened

---
# Step 2 — Fix Xdebug Configuration (Using the File Shown in phpinfo())
(Everything clearly marked as **run in container**, **run on host**, or **browser**)

---


## 2.2 — Edit the Correct Xdebug INI File
Run in **container**:

```bash
sudo nano /etc/php/8.3/mods-available/xdebug.ini
````

Inside the file, update it to:

### ❌ Wrong (current)

```
xdebug.client_host = xdebug://gateway
xdebug.client_port = 30001
```

### ✔ Correct (keep your port 30001)

```
xdebug.client_host = host.docker.internal
xdebug.client_port = 30001
```

Also confirm these:

```
xdebug.mode = debug,develop
xdebug.start_with_request = trigger
xdebug.discover_client_host = 0
xdebug.idekey = PHPSTORM

xdebug.log = /tmp/xdebug.log
xdebug.log_level = 7
```

Save file and exit nano.

---

## 2.3 — Ensure Log File Is Writable

Run **in container**:

```bash
sudo touch /tmp/xdebug.log
sudo chmod 666 /tmp/xdebug.log
sudo ls -l /tmp/xdebug.log
```

* [ ] Checked

```bash
sudo chown www-data:www-data /tmp/xdebug.log
```

* [ ] Checked

---

## 2.4 — Restart PHP-FPM or Restart Container

If PHP-FPM inside container:

Run **in container**:

```bash
sudo service php8.3-fpm restart
```

* [ ] Checked

---

## 2.5 — Re-Verify Settings with phpinfo()

Run **in browser** again:

```
/admin/reports/status/php
```

Scroll to the xdebug section and confirm:

```
xdebug.client_host => host.docker.internal
xdebug.client_port => 30001
xdebug.log => /tmp/xdebug.log
```

✔ No warnings
✔ No "could not be opened"
✔ No `xdebug://gateway`

* [ ] Checked
