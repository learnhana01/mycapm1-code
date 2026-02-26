const cds = require('@sap/cds');
const { Employees } = cds.entities;

module.exports = srv => {
  const db = cds.db;

  srv.on('READ', 'Employees', async req => {

    const results = await db.run(
      SELECT.from(Employees)
            // .where({ FirstName: 'Veer' })
    );

    return results;
  });
};