import { LightningElement } from 'lwc';

export default class DownloadPdfButton extends LightningElement {
    contentVersionId = '068dM000006v4GLQAY';

    get downloadUrl() {
        return `https://jayanthkoralladevhub-2d7-dev-ed.develop.my.salesforce.com/sfc/p/dM00000CDveZ/a/dM0000004RzJ/LsyUJryLWn6wbd9MsvHKhlLMDfCB2bOvOdrATJyhPUM`;
    }

    handleDownload() {
        const anchor = document.createElement('a');
        anchor.href = this.downloadUrl;
        anchor.target = '_blank';  // Open in a new tab (prevents security errors)
        anchor.download = 'MyResume.pdf'; // Suggests filename
        document.body.appendChild(anchor);
        anchor.click();
        document.body.removeChild(anchor);
    }
}