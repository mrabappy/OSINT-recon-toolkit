<p align="center">
  <img src="./assets/banner.svg" width="100%" alt="OSINT Recon Toolkit Banner"/>
</p>

<p align="center">
  <code>Passive Recon</code> &nbsp; <code>DNS &amp; WHOIS</code> &nbsp; <code>Header Analysis</code> &nbsp; <code>Authorized Scope Only</code>
</p>

<hr/>

<h3>Overview</h3>
<p>
  A lightweight collection of scripts, workflows, and study notes for open source intelligence (OSINT) and passive target footprinting—focused on public DNS records, WHOIS metadata, HTTP security headers, and structured documentation during cybersecurity training.
</p>

<blockquote>
  <strong>Disclaimer:</strong> Use these scripts and workflows strictly on domains you own, authorized training targets, or programs with explicit written permission (such as responsible-disclosure bug bounty scopes). Avoid running automated queries against third-party systems without consent, and do not commit private target outputs to a public repository.
</blockquote>

<h3>Toolkit Modules</h3>

<table>
  <tr>
    <th>Module / File</th>
    <th>Purpose</th>
    <th>Status</th>
  </tr>
  <tr>
    <td><strong>scripts/passive-recon.sh</strong></td>
    <td>Automates WHOIS summary, DNS records (A/AAAA/MX/NS/TXT), HTTP security header checks, and <code>robots.txt</code> / <code>security.txt</code> lookups</td>
    <td><code>Ready</code></td>
  </tr>
  <tr>
    <td><strong>01-domain-and-dns</strong></td>
    <td>WHOIS, registrar history, DNS record analysis &amp; subdomain discovery notes</td>
    <td><code>Planned</code></td>
  </tr>
  <tr>
    <td><strong>02-email-and-headers</strong></td>
    <td>Email header parsing, SPF / DKIM / DMARC checks &amp; spoofing-defense review</td>
    <td><code>Planned</code></td>
  </tr>
  <tr>
    <td><strong>03-metadata-and-web-footprint</strong></td>
    <td>Technology fingerprinting, public document metadata review &amp; search dorking notes</td>
    <td><code>Planned</code></td>
  </tr>
  <tr>
    <td><strong>checklists/osint-workflow.md</strong></td>
    <td>Step-by-step passive reconnaissance checklist for labs &amp; assessments</td>
    <td><code>Planned</code></td>
  </tr>
</table>

<h3>Quick Start (Linux / Kali Linux)</h3>
<p>Run the passive domain profiling script against an authorized domain (for example, <code>example.com</code>):</p>

<pre><code>git clone https://github.com/mrabappy/OSINT-recon-toolkit.git
cd OSINT-recon-toolkit
chmod +x scripts/passive-recon.sh
./scripts/passive-recon.sh example.com</code></pre>

<p>Results are printed to the terminal and saved locally inside <code>output/</code> as a timestamped <code>.txt</code> report.</p>

<h3>Tools &amp; Dependencies</h3>
<p>
  <code>Bash</code> <code>dig (dnsutils)</code> <code>whois</code> <code>curl</code> <code>grep / sed</code> <code>Kali Linux</code>
</p>

<h3>Repository Structure</h3>
<pre><code>OSINT-recon-toolkit/
├── assets/banner.svg
├── 01-domain-and-dns/
├── 02-email-and-headers/
├── 03-metadata-and-web-footprint/
├── checklists/
├── scripts/
│   └── passive-recon.sh
├── .gitignore
└── README.md</code></pre>

<hr/>

<p align="center">
  Maintained by <a href="https://github.com/mrabappy"><strong>Mohammad Romjun Ali Bappy (@mrabappy)</strong></a> &nbsp;|&nbsp; <a href="mailto:romjunalibappy@gmail.com">Contact via Email</a>
</p>
