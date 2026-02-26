const cds = require('@sap/cds')
const { SELECT, INSERT, UPDATE, DELETE } = cds.ql

module.exports = (srv) => {

  const {
    readEmployees,
    insertEmployee,
    updateEmployee,
    deleteEmployee
  } = srv.entities


  // 🔍 READ
  srv.on("READ", readEmployees, async (req) => {
    console.log("READ triggered")

    return await cds.tx(req).run(
      SELECT.from(readEmployees).where({ FirstName: "Veer" })
    )
  })


  // ➕ CREATE
  srv.on("CREATE", insertEmployee, async (req) => {
    console.log("CREATE triggered")
    console.log("Payload:", req.data)

    await cds.tx(req).run(
      INSERT.into(insertEmployee).entries(req.data)
    )

    return req.data
  })


  // ✏ UPDATE
  srv.on("UPDATE", updateEmployee, async (req) => {
    console.log("UPDATE triggered")
    console.log("Payload:", req.data)

    await cds.tx(req).run(
      UPDATE(updateEmployee)
        .set({ FirstName: req.data.FirstName })
        .where({ ID: req.data.ID })
    )

    return req.data
  })


  // ❌ DELETE
  srv.on("DELETE", deleteEmployee, async (req) => {
    console.log("DELETE triggered")
    console.log("Payload:", req.data)

    await cds.tx(req).run(
      DELETE.from(deleteEmployee)
        .where({ ID: req.data.ID })
    )

    return req.data
  })

}