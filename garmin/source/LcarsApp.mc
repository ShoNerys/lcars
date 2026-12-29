import Toybox.Application;
import Toybox.WatchUi;

class LcarsApp extends Application.AppBase {

    function initialize() {
        AppBase.initialize();
    }

    function getInitialView() {
        return [ new LcarsView() ];
    }
}
