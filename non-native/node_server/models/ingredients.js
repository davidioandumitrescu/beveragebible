const db = require('./db');

exports.getAll = () => {
    return new Promise((resolve, reject) => {
        db.all('SELECT * FROM ingredients', [], (err, rows) => {
            if (err) reject(err);
            else resolve(rows);
        });
    });
}

exports.getById = (id) => {
    return new Promise((resolve, reject) => {
        db.get('SELECT * FROM ingredients WHERE id = ?', [id], (err, row) => {
            if (err) reject(err);
            else resolve(row);
        });
    });
}

exports.create = (name, alcoholContent, details) => {
    return new Promise((resolve, reject) => {
        db.run(
            'INSERT INTO ingredients (name, alcoholContent, details) VALUES (?, ?, ?)',
            [name, alcoholContent, details],
            function (err) {
                if (err) reject(err);
                else resolve({
                    id: this.lastID,
                    name,
                    alcoholContent,
                    details
                });
            }
        );
    });
}

exports.delete = (id) => {
    return new Promise((resolve, reject) => {
        db.run('DELETE FROM ingredients WHERE id = ?', [id], function (err) {
            if (err) reject(err);
            else resolve({changes: this.changes});
        });
    });
}

exports.update = (id, name, alcoholContent, details) => {
    return new Promise((resolve, reject) => {
        db.run(
            'UPDATE ingredients SET name = ?, alcoholContent = ?, details = ? WHERE id = ?',
            [name, alcoholContent, details, id],
            function (err) {
                if (err) reject(err);
                else resolve({ id: id, name, alcoholContent, details, changes: this.changes });
            }
        );
    });
}