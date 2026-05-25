import snowflake.connector
import hashlib
import json
import os
from datetime import datetime
from git import Repo

# =====================================================
# CONFIGURATION
# =====================================================

DATABASE_NAME = "SALES_DEV"

LOCAL_REPO_PATH = r"C:\Users\MallikharjunaraoGude\Downloads\ddl_scripts\Snowflake_ddl_versioning"

# =====================================================
# LOAD GIT REPOSITORY
# =====================================================

repo = Repo(LOCAL_REPO_PATH)

# =====================================================
# SNOWFLAKE CONNECTION
# =====================================================

conn = snowflake.connector.connect(
    user='CHINNA',
    password='Chinnamaya@123',
    account='KWEQZLG-IF45305',
    warehouse='COMPUTE_WH',
    database='SALES_DEV',
    schema='PUBLIC'
)

cursor = conn.cursor()

# =====================================================
# GET DATABASE DDL
# =====================================================

query = f"""
SELECT GET_DDL('DATABASE', '{DATABASE_NAME}')
"""

cursor.execute(query)

ddl_output = cursor.fetchone()[0]

# =====================================================
# GENERATE HASH
# =====================================================

current_hash = hashlib.sha256(
    ddl_output.encode()
).hexdigest()

# =====================================================
# METADATA LOCATION
# =====================================================

metadata_folder = os.path.join(
    LOCAL_REPO_PATH,
    DATABASE_NAME,
    "metadata"
)

os.makedirs(metadata_folder, exist_ok=True)

hash_file_path = os.path.join(
    metadata_folder,
    "latest_hash.json"
)

previous_hash = None

# =====================================================
# READ PREVIOUS HASH
# =====================================================

if os.path.exists(hash_file_path):

    with open(hash_file_path, "r") as file:

        metadata = json.load(file)

        previous_hash = metadata.get("hash")

# =====================================================
# COMPARE HASHES
# =====================================================

if current_hash == previous_hash:

    print("No schema changes detected")

else:

    # =================================================
    # CREATE DATE FOLDER
    # =================================================

    today = datetime.now().strftime("%Y-%m-%d")

    output_folder = os.path.join(
        LOCAL_REPO_PATH,
        DATABASE_NAME,
        today
    )

    os.makedirs(output_folder, exist_ok=True)

    output_file_path = os.path.join(
        output_folder,
        "output.sql"
    )

    # =================================================
    # WRITE OUTPUT FILE
    # =================================================

    with open(output_file_path, "w", encoding="utf-8") as file:

        file.write(ddl_output)

    print(f"DDL stored at: {output_file_path}")

    # =================================================
    # UPDATE HASH FILE
    # =================================================

    hash_data = {
        "database":"SALES_DEV",
        "last_updated": today,
        "hash": current_hash
    }

    with open(hash_file_path, "w") as file:

        json.dump(hash_data, file, indent=4)

    # =================================================
    # GIT OPERATIONS
    # =================================================

    repo.git.add(all=True)

    repo.index.commit(
        f"Updated DDL backup for {DATABASE_NAME} on {today}"
    )

    origin = repo.remote(name='origin')

    origin.push()

    print("Changes pushed to GitHub successfully")

# =====================================================
# CLEANUP
# =====================================================

cursor.close()

conn.close()