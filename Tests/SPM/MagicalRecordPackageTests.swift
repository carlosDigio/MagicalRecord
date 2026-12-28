import CoreData
import MagicalRecord
import XCTest

final class MagicalRecordPackageTests: XCTestCase {
    override func setUp() {
        super.setUp()
        let name = NSAttributeDescription()
        name.name = "name"
        name.attributeType = .stringAttributeType
        let entity = NSEntityDescription()
        entity.name = "Item"
        entity.properties = [name]
        let model = NSManagedObjectModel()
        model.entities = [entity]
        NSManagedObjectModel.mr_setDefaultManagedObjectModel(model)
        MagicalRecord.setupCoreDataStackWithInMemoryStore()
    }

    override func tearDown() {
        MagicalRecord.cleanUp()
        super.tearDown()
    }

    func testSaveAndFetchThroughThePackage() {
        MagicalRecord.save(blockAndWait: { context in
            let item = NSEntityDescription.insertNewObject(forEntityName: "Item", into: context)
            item.setValue("first", forKey: "name")
        })

        let request = NSFetchRequest<NSManagedObject>(entityName: "Item")
        let items = try? NSManagedObjectContext.mr_default().fetch(request)
        XCTAssertEqual(items?.first?.value(forKey: "name") as? String, "first")
    }
}
