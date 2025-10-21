import { LightningElement, api } from 'lwc';


export default class FileUploaderComponent extends LightningElement {
    //recordId = 'a01dM00002DovYtQAJ'; // Assign the hardcoded value properly
    @api recordId;
    // Accepted file formats
    get acceptedFormats() {
        return ['.png', '.jpg', '.jpeg'];
    }
    
    // Handler for when a file is uploaded
    handleUploadFinished(event) {
        console.log("Record ID:", this.recordId); // Log the hardcoded recordId
        alert("Record ID is: " + this.recordId); // Display the recordId
        
        // Get the list of uploaded files
        const uploadedFiles = event.detail.files;
        alert("No. of files uploaded: " + uploadedFiles.length);
    }
}