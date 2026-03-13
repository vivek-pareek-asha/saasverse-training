import { LightningElement, api } from 'lwc';
import verifyFromOrgB from '@salesforce/apex/CustomerVerificationOrgBService.verifyFromOrgB';
import { ShowToastEvent } from 'lightning/platformShowToastEvent';
import { RefreshEvent } from 'lightning/refresh';

export default class Button extends LightningElement {

    @api recordId;
    result;
    isLoading = false;

    verifyCustomer(){

        this.isLoading = true;

        verifyFromOrgB({ accountId: this.recordId })
        .then(res => {

            this.result = res;
            this.isLoading = false;

            let toastVariant = 'success';
            let toastMessage = 'Customer Verified Successfully';

            if(res.verificationStatus !== 'Verified'){
                toastVariant = 'error';
                toastMessage = 'Verification Failed';
            }

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Verification Result',
                    message: toastMessage,
                    variant: toastVariant
                })
            );

            // Refresh the page
            this.dispatchEvent(new RefreshEvent());

        })
        .catch(error => {

            this.isLoading = false;

            this.dispatchEvent(
                new ShowToastEvent({
                    title: 'Error',
                    message: error.body.message,
                    variant: 'error'
                })
            );

        });
    }
}