const cds = require('@sap/cds')
const { SELECT } = cds.ql

module.exports = srv => {

    srv.on('getHighestSalary', async (req) => {
        try {

            const { Department } = req.data   // ✅ get input parameter

            const { Employees } = cds.entities('india.db')

            const result = await cds.run(
                SELECT.one`max(Salary) as highestSalary`
                    .from(Employees)
                    .where({ Department })
            )

            return result?.highestSalary || null

        } catch (error) {
            console.error('Error fetching highest salary:', error)
            req.error(500, 'Internal Server Error')
        }
    })
}