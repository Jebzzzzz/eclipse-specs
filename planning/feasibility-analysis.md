# Feasibility Analysis

TITLE: Development of a Web-Based Internship Documentation and Report Preparation System using React and Supabase for On-the-Job Training Students
TEAM: Noecier

## Items

```csv
# Baseline (Conservative 5% growth, Default benchmark, 10% discount): Y0 PHP 41,330; NPV +PHP 148,712; first surplus Y3, full payback Y9.
# Best tolerance and benchmark: Conservative (5%) + Conventional Tech (NPV +PHP 1,260,189; payback Y6) vs Accelerated Tech (+PHP 340,949; Y8).
# Higher-headcount tolerances turn negative: Balanced 8% (NPV -PHP 1.63M to -PHP 0.48M), Growth-Oriented 14% (-PHP 5.17M to -PHP 3.87M), Aggressive 20% (-PHP 17.87M to -PHP 16.05M).
# What-ifs on Conservative/Default: 25% slower adoption -> NPV -PHP 1,836,390 (no payback); 20% lower prices -> -PHP 1,439,369; 1-yr launch delay -> -PHP 1,479,884.
# Team size sensitivity: +1 Web Developer in Y4-10 drops NPV to -PHP 1,242,903 (no payback); solo Technical Lead lifts NPV to +PHP 3,045,622 (payback Y4).
# Most critical assumption: student paid adoption volume (25% slowdown swings NPV by -PHP 1.99M), followed by keeping payroll lean past the Y4 salary step-up.
Type,Category,Item,Description,Value per Year,From Year,Thru Year,Stable,Staff
Inflow,Core Inflows,Subscription revenue,Student Pro: 200 monthly subscribers x PHP 69 a month,165600,1,2,No,
Inflow,Core Inflows,Subscription revenue,Student Pro: 850 monthly subscribers x PHP 69 a month,703800,3,5,No,
Inflow,Core Inflows,Subscription revenue,Student Pro: 1700 monthly subscribers x PHP 69 a month,1407600,6,10,No,
Inflow,Core Inflows,Feature upgrades,Report export and AI pack: 400 students x PHP 99,39600,1,2,No,
Inflow,Core Inflows,Feature upgrades,Report export and AI pack: 1200 students x PHP 99,118800,3,5,No,
Inflow,Core Inflows,Feature upgrades,Report export and AI pack: 2200 students x PHP 99,217800,6,10,No,
Inflow,Core Inflows,Subscription revenue,HEI department portal: 12 departments x PHP 36000 a year,432000,5,10,No,
Inflow,Core Inflows,Setup fees,HEI portal onboarding: 4 new departments x PHP 15000,60000,5,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses","DTI national registration, barangay, mayor's permit, BIR books and invoices",11030,0,0,Yes,
Outflow,Intangible Assets,Computer software,Domain registration and initial OpenAI API testing credits,3300,0,0,Yes,
Outflow,Professional Services,Consultancy,Outsourced UI/UX branding and logo design package,12000,0,0,Yes,
Outflow,Professional Services,Legal,"RA 10173 data privacy policy, terms, and initial PIA review",15000,0,0,Yes,
Outflow,Personnel Services,Honoraria,Two founders' stopgap honoraria (PHP 8000 a month each),192000,1,3,Yes,
Outflow,Labor and Wages,Labor and wages,Full-time founding team salaries,,4,10,Yes,Business Lead;Technical Lead
Outflow,Intangible Assets,Computer software,Domain renewal and Supabase Pro plan (USD 25 a month),21000,1,3,Yes,
Outflow,Intangible Assets,Computer software,"Domain, Supabase Pro compute/storage add-ons, and SMTP service",54000,4,10,No,
Outflow,Intangible Assets,Others,OpenAI API usage for student grammar and clarity enhancement,12000,1,3,No,
Outflow,Intangible Assets,Others,OpenAI API usage scaled for student and HEI enhancement volume,60000,4,10,No,
Outflow,Equipment and Machinery,ICT equipment,Two replacement development laptops for founders,90000,4,4,Yes,
Outflow,Equipment and Machinery,ICT equipment,Second cycle replacement development laptops for founders,96000,8,8,Yes,
Outflow,Communication Expenses,Internet subscription,Fiber internet allowance for two remote founders,40800,1,10,Yes,
Outflow,Operating Expenses,Advertising,Targeted Facebook and TikTok ads for campus OJT communities,24000,1,3,No,
Outflow,Operating Expenses,Advertising,Expanded social media and university event digital promotion,60000,4,10,No,
Outflow,Professional Services,Auditing,Outsourced bookkeeping and quarterly BIR tax filing,18000,1,3,Yes,
Outflow,Professional Services,Auditing,"Monthly bookkeeping, payroll filings, and annual tax compliance",42000,4,10,Yes,
Outflow,Professional Services,Legal,NPC Data Privacy Act compliance and HEI contract review,15000,5,5,Yes,
Outflow,Financial Expenses,Bank charges,PayMongo GCash and Maya gateway fees (~2.5% of receipts),5130,1,2,No,
Outflow,Financial Expenses,Bank charges,PayMongo GCash and Maya gateway fees (~2.5% of receipts),20565,3,4,No,
Outflow,Financial Expenses,Bank charges,PayMongo GCash and Maya gateway fees (~2.5% of receipts),34000,5,5,No,
Outflow,Financial Expenses,Bank charges,PayMongo GCash and Maya gateway fees (~2.5% of receipts),53500,6,10,No,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",Annual barangay clearance and mayor's business permit renewal,6500,1,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",DTI national business name five-year renewal,2030,5,5,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",DTI national business name five-year renewal,2030,10,10,Yes,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR 3% percentage tax on gross receipts,6156,1,2,No,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR 3% percentage tax on gross receipts,24678,3,4,No,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR 3% percentage tax on gross receipts,40800,5,5,No,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR 3% percentage tax on gross receipts,64200,6,10,No,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR graduated income tax on net taxable income above PHP 250000,25000,6,8,No,
Outflow,"Taxes, Insurance, and Other Fees","Taxes, duties, and licenses",BIR graduated income tax on net taxable income above PHP 250000,60000,9,10,No,
```
