// ======================================================
// CRUD - training_routines
// ======================================================

// INSERT ONE
db.training_routines.insertOne({
    memberDni: "40111222",
    trainingType: "Strength",
    duration: 60,
    date: new Date("2026-07-10"),
    exercises: [
        {
            name: "Bench Press",
            sets: 4,
            reps: 10,
            weight: 70,
            rest: 90
        },
        {
            name: "Squat",
            sets: 4,
            reps: 8,
            weight: 100,
            rest: 120
        }
    ]
});

// INSERT MANY
db.training_routines.insertMany([
{
    memberDni: "40222333",
    trainingType:"Cardio",
    duration:45,
    date: new Date("2026-07-10"),
    exercises:[
        {
            name:"Treadmill",
            sets:1,
            reps:1,
            rest:0
        }
    ]
},
{
    memberDni: "40333444",
    trainingType:"Functional",
    duration:50,
    date: new Date("2026-07-10"),
    exercises:[
        {
            name:"Burpees",
            sets:5,
            reps:15,
            rest:60
        }
    ]
}
]);

// FIND 1
db.training_routines.find({
    $and:[
        {trainingType:"Strength"},
        {duration:{$gte:60}}
    ]
});

// FIND 2
db.training_routines.find({
    $or:[
        {trainingType:/Card/i},
        {duration:{$gte:50}}
    ]
});

// UPDATE
db.training_routines.updateOne(
    {memberDni:"40111222"},
    {
        $push:{
            exercises:{
                name:"Deadlift",
                sets:3,
                reps:8,
                weight:120,
                rest:120
            }
        }
    }
);

// DELETE
db.training_routines.deleteOne({
    memberDni:"40333444"
});