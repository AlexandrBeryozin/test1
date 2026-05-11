<app>

    <div class="container text-center mt-5">
        <h1>{ name || 'Enter yo name' }</h1>
        <button class="btn btn-primary" onclick="{ open }">open modal</button>
    </div>

    <div class="modal" id="myModal">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">enter yo name</h5>
                </div>
                <div class="modal-body">
                    <input type="text" class="form-control" placeholder="name" onkeyup="{ checkEnter }">
                </div>
            </div>
        </div>
    </div>



    <script>
        let name = ''
        this.on('mount', function () {
            this.modal = new bootstrap.Modal(
                document.getElementById('myModal')
            )
        })
        this.open = function () {
            this.modal.show()
        }

        this.checkEnter = function(e) {
            if (e.keyCode === 13) {
                if(!isNaN(e.target.value)) {
                    console.log("Name contains number or special character")
                } else {
                    this.name = e.target.value
                    this.modal.hide()
                }
            }
        }





    </script>
</app>