import 'package:flutter/material.dart';
import 'package:webview_flutter/webview_flutter.dart';

class HLSPlayerWidget extends StatefulWidget {
  final String streamUrl;

  const HLSPlayerWidget({super.key, required this.streamUrl});

  @override
  State<HLSPlayerWidget> createState() => _HLSPlayerWidgetState();
}

class _HLSPlayerWidgetState extends State<HLSPlayerWidget> {
  late WebViewController _controller;

  @override
  void initState() {
    super.initState();
    _controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..setBackgroundColor(Colors.black)
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (String url) {},
          onPageFinished: (String url) {},
          onWebResourceError: (WebResourceError error) {
            debugPrint('WebView error: ${error.description}');
          },
        ),
      )
      ..loadRequest(Uri.parse('about:blank'));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _loadHLSPlayer();
  }

  void _loadHLSPlayer() {
    final html = '''
<!DOCTYPE html>
<html>
<head>
  <meta name="viewport" content="width=device-width, initial-scale=1.0">
  <script src="https://cdn.jsdelivr.net/npm/hls.js@latest"></script>
  <style>
    * { margin: 0; padding: 0; box-sizing: border-box; }
    body { background: #000; display: flex; justify-content: center; align-items: center; height: 100vh; }
    video { width: 100%; height: 100%; max-width: 100%; max-height: 100%; }
    #status { position: absolute; color: #9CA3AF; font-family: sans-serif; font-size: 14px; }
  </style>
</head>
<body>
  <div id="status">Loading stream...</div>
  <video id="video" controls></video>
  <script>
    var video = document.getElementById('video');
    var statusDiv = document.getElementById('status');
    var hlsUrl = "${widget.streamUrl}";
    
    if (Hls.isSupported()) {
      var hls = new Hls({
        enableWorker: true,
        lowLatencyMode: true,
      });
      hls.loadSource(hlsUrl);
      hls.attachMedia(video);
      hls.on(Hls.Events.MANIFEST_PARSED, function() {
        statusDiv.style.display = 'none';
        video.play();
      });
      hls.on(Hls.Events.ERROR, function(event, data) {
        statusDiv.innerHTML = 'Error: ' + data.type;
      });
    } else if (video.canPlayType('application/vnd.apple.mpegurl')) {
      video.src = hlsUrl;
      video.addEventListener('loadedmetadata', function() {
        statusDiv.style.display = 'none';
        video.play();
      });
    } else {
      statusDiv.innerHTML = 'HLS not supported in this browser';
    }
  </script>
</body>
</html>
''';
    _controller.loadRequest(Uri.dataFromString(html, mimeType: 'text/html'));
  }

  @override
  Widget build(BuildContext context) {
    return WebViewWidget(controller: _controller);
  }
}