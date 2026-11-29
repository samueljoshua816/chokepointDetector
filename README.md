## Project Name: Chokepoint Detector
Description: A web application that tells users what the hardest part of a level may be, a chokepoint, based on records associated with the level.

## The Problem
Many people attempting to break into top play in Geometry Dash may not know the ins and outs of a level before they start pouring thousands of attempts into a level. The aim of this project is to use the records associated with a certain level that have been submitted through the Pointercrate Demon List to find out where chokepoints, or parts of a level that are way more difficult than others, may be. This would allow the user to realize which parts truly need more practice than others.

## How it Works
The Python file: `scripts/recordAccess.py` calls the Pointercrate API for the top 150 levels, then fetches every record on each level. It saves all records to `data/records.json` and basic level info to `data/levels.json`.

Records are then filtered using `scripts/recordFilter.py` and only progress records (anything below 100%), are saved to `data/progress_records.json`. The program then prints a breakdown for each level.

A React + TypeScript app, built with Vite, reads the JSON files directly:
/ lists all 150 levels, sorted by rank.
/level/:id shows one level's progress records, its worst chokepoint (the most common death percentage), and a D3.js "death bar": a number line from the level's list percentage to 99%, shaded from white, which represents no deaths at that percentage, to red, which represents a lot of deaths at that percentage.

In replacement of a traditional cron job, Windows Task Scheduler runs update_records.bat, which triggers a re-run of both pythons scripts and commits the new data to GitHub. (This runs locally because Pointercrate blocks requests from GitHub Actions' cloud servers.)

**System Design**
![System design diagram](images/ChokepointDetector%20-%20System%20Design.png)

## Tech Stack
- **Languages:** Python, TypeScript, HTML, CSS, Batch
- **Python libraries:** requests, json, time, pathlib, collections
- **Frontend:** React, Vite, React Router
- **Visualization:** D3.js
- **Data source:** Pointercrate API
- **Data storage:** JSON files
- **Automation:** Windows Task Scheduler
- **Version control:** Git, GitHub

## Step-By-Step Set Up
**Installing Git**

Run this command in terminal:
```bash
winget install --id Git.Git -e --source winget
```

Verify:
``` bash
git --version
```

**Installing Node.js & npm**

Run this command in terminal:
```bash
winget install OpenJS.NodeJS.LTS
```

Verify:
``` bash
node -v
npm -v
```

**Installing Python**

Run this command in terminal:
```bash
winget install -e --id Python.Python.3.14
```

Verify:
``` bash
python --version
pip --version
```

If a **ModuleNotFoundError** is caught when running `scripts/update_records.bat` because it cant find requests, run this in Command Prompt:
``` bash
python -m pip install requests
```

**Run Project**
``` bash
git clone https://github.com/samueljoshua816/chokepointDetector.git
cd chokepointDetector/latest
npm install
npm run dev
```

Open http://localhost:5173/ once the terminal processes the commands.

**Refresh Record Data (Input)**
Open a new terminal in the project root (`chokepointDetector/`):
``` bash
pip install requests
python scripts/recordAccess.py
python scripts/recordFilter.py
```

**Sample Output (Record Access)**
```
1 | GRIEF: 0 records
2 | Artemis 13: 0 records
3 | Society: 2 records
4 | Thinking Space II: 6 records
5 | Amethyst: 1 records
...
146 | Levigo: 36 records
147 | Checked Steam: 32 records
148 | Heavenly Sakupen: 51 records
149 | UNKNOWN: 587 records
150 | SPIRIT OVERCLOCK: 4 records
```

**Sample Output (Record Filter)**
```
3 | Society | 1 / 2
4 | Thinking Space II | 4 / 6
5 | Amethyst | 0 / 1
6 | Flamewall | 3 / 6
7 | Tidal Wave | 7 / 15
...
146 | Levigo | 0 / 36
147 | Checked Steam | 0 / 32
148 | Heavenly Sakupen | 0 / 51
149 | UNKNOWN | 19 / 587
150 | SPIRIT OVERCLOCK | 0 / 4
977 / 11977 are progress records
```

**Home page (/)**: a list of all 150 levels (#1 - GRIEF, #2 - Artemis 13, ... #150 - SPIRIT OVERCLOCK). Click any level to open its page.

![Main page Showing the List of Levels](images/MainPageOutput.png)

**Level page (/level/:id)**: for example, #7 shows 7 progress records, a worst chokepoint of 77%, and a death bar where 77% is the darkest red segment. Hover over any segment to see its exact death count.

![Level page showing chokepoint and death bar](images/LevelPageOutput.png)

**Windows Task Scheduler**
1. Open **Task Scheduler** and click **Create Task**.
2. **General:** name it `Update Records` and select **Run only when user is logged on**.
3. **Triggers:** New → **Daily** at **12:00 AM**, check **Repeat task every** and type `12 hours`, for a duration of **Indefinitely**.
4. **Actions:** New → **Start a program** → browse to `update_records.bat` in the scripts folder.
5. **Settings:** check **Run task as soon as possible after a scheduled start is missed**.
6. Click **OK**, then right-click the task → **Run** to test it.

## Roadmap
- [x] Set up the basics of the GitHub repository. This includes the README.md file, the Eisenhower Matrix, and the system design diagram.
- [x] Connect the Pointercrate API to a Python script. Ensure that you don't run into API errors.
- [x] Finally, send the API call results to a .json file.
- [x] Display the results of a single level with React.
- [x] Once one level's results are displayed, ensure that you can load other levels' results on different pages through React Router.
- [x] Build the death % distribution map for each level using D3.js
- [x] Custom coloring based on how often players die to a certain % in a level in comparison to other % s (Scheduled Feature).
- [ ] Navigation between level pages
- [ ] Cron job to keep updating the page with new records that meet the minimum % requirement, but aren't completion records, and to add new levels and their data if they enter the top 150. (Replaced with Windows Task Scheduler & also a Scheduled Feature)
- [x] Host on Vercel (Scheduled Feature)

**MVP**:
At minimum, the project must:
1) Call the Pointercrate API from the project's Python script without errors.
2) Save the results of the API call to a '.json' file.
3) Display that file's data for a single level in a React app built with Vite.

## LINKS
**Eisenhower Matrix**: https://docs.google.com/document/d/1Af2WJiBBujM8FoQLbVodeT3RNRVhIqfdiU_j_KqRys4/edit?usp=sharing

**System Design**: https://canva.link/ng76av75qupahyh

**Vercel**: https://chokepoint-detector.vercel.app/

## Demo: 
https://youtu.be/TOt5Pd5OfVk