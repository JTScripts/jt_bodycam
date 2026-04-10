let interval = null;

window.addEventListener('message', function(event) {

    if (event.data.action === "askUnit") {
        document.getElementById("unitInputBox").style.display = "flex";
    }

    if (event.data.action === "show") {

        document.getElementById("bodycam").style.display = "flex";

        let job = event.data.job.toLowerCase();
        let lastname = event.data.lastname;
        let unit = event.data.unit;

        let icon = `icons/${job}.png`;

        fetch(icon).then(res => {
            if (!res.ok) icon = "icons/unemployed.png";
            document.getElementById("jobicon").src = icon;
        });

        document.getElementById("unit").innerHTML = `[${unit}]`;
        document.getElementById("officer").innerHTML = `Officer ${lastname}`;

        document.getElementById("beep").play();

        if (interval) clearInterval(interval);

        interval = setInterval(() => {
            const now = new Date();
            const date = now.toLocaleDateString('en-US');
            const time = now.toLocaleTimeString('en-US', {
                hour: '2-digit',
                minute: '2-digit',
                hour12: true
            });

            document.getElementById("datetime").innerHTML = `${date} ${time}`;
        }, 1000);
    }

    if (event.data.action === "hide") {
        document.getElementById("bodycam").style.display = "none";
        if (interval) clearInterval(interval);
    }
});

document.getElementById("unitConfirm").onclick = function() {
    let value = document.getElementById("unitInput").value;

    if (!value || value < 1 || value > 999) return;

    document.getElementById("unitInputBox").style.display = "none";

    fetch(`https://${GetParentResourceName()}/unitSelected`, {
        method: "POST",
        body: JSON.stringify({ unit: value })
    });
};
