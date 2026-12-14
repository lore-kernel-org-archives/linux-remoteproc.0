Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797273990;
	b=Sd1SGdHcQbvJQ5J6nlixggkju9mWpn6TL5O3LMOBKmUWKrZS38/iSK/u5V+E2Fzm0/pV
	 IwbfD/kG1NZdOTceD0+EZJRlIjJ98SVbUpJcB7eKzZjja/qN24PM0Yo39r5NJoodM4GjX
	 /UKxK7fBHMuR18cDql/dcpD9LckbtoA5YopE1yxHW/IeUjF9/e/MzgNuWXvESZ9pI9Ge1
	 SmnKLXygWMGGa2zc1FQ722dLZ0ZcWf+qmpkPNd8FV6kZYRzr3oU/+FFKA9xmkKb48QE4e
	 PFalsa8wDUoX+JmqKKD6zL+2btezZx4HFCMneFfEOf2DgU+WTZIOqxXLBoxMAkXaBYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797273990;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=9LN3hgUNQ8KxpM9S3/BscIulU/5xljs9DSt/JeLiRrI=;
	b=FWW0+SrbFF7OABezwGjZXLEGlK0PwfsJw372sY0uGNXq4mWfOFfiZilEpP5Q2MC5ETGE
	 UetJlrbJ0eQjhBnkykb9jmlCHTHRxNt/DC0PAEKjn/1HlqKzQ2joUd57Na3JcF7dawLy3
	 X+lZlJSTMI3PPFN24tZhD7PUwMQRo8vnJjv/9XA9VkjKGPbBFUxJlyTMhnZxcfQFnJaHV
	 gZNMnYagI85rg2S1vHaqc5ugqvbHEuRIohUX1CoP7bQMDKp/4zDiRd3D0xf4AU4Sk36ET
	 o/2p27Sl/g6Qc7YuYbyqCG2i1GK0PLMJcf3x9DseD4Qpd7d5nKleA+2Bnl57JjsN7EA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QFIn7bO5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CFFE606A31F;
	Mon, 14 Dec 2026 18:46:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CFFE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=QFIn7bO5
ARC-Seal: i=1; a=rsa-sha256; t=1797273971; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=DraIN0a9Rwb3UlEMf/NdB8OVTXmVXEkp9FEmI6z2KDfWc5rz+2bA4jLxxijf0L4p+6VBl1U/Ozh/OgifYZV0Em9N9x17SPz3L+ZsalaJg+p6Tjp7iBlk9FV/MwatyykhzGducgHy1/rUNTOWg0xWNWcCGIkJxSkgmBKo2CrWpwc=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797273971; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9LN3hgUNQ8KxpM9S3/BscIulU/5xljs9DSt/JeLiRrI=; 
	b=M4quXPD7YHrETr9D9jhdk0dmnFB3ydXRMbLyn+pHC1qwpHBBpVvhZvMqbX/HeElBIxE1YsOAVE2h9xsa3PVLPL/PWeyVyIG05iW20UztQBWLmW6+6aOymXfLDAzRVYsi6dK2I5cuvzzQBPmnQq0gcVbOzk8xFlmlAK/0taDquCo=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=QFIn7bO54g4UHELIlBwoIxoxPz9V1VkRSxnsf4JtxyvKQdHBw+AAoacIGbe1D3gLanbMBSYpMS6rzwo6dXTYl6KmpWoDuCyZjiViz4hO9dr0ooPIrV1HVqG2Hl34uP50XUDSBP2vM0EodLy6Osk7hy9Aat/eQkGSzbzIF9tn9Ro=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=9LN3hgUNQ8KxpM9S3/BscIulU/5xljs9DSt/JeLiRrI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797273970367846.4321230383684;
	Tue, 15 Dec 2026 00:16:10 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH v2 0/3] remoteproc: qcom: pas: Add Camano remoteproc
 support
Date: Mon, 14 Dec 2026 18:45:40 +0000
Message-Id: <20261214-camano-remoteproc-v2-0-a04dc8dc8d0f@inferno0230.in>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Oyw6CMBBFf4V0bU1bHkFX/odhUdpBxoQWp4VoC
 P9uQRN3Ls/k3ntmYQEIIbBztjCCGQN6l0AdMmZ67W7A0SZmSqhKKllwowftPCcYfISRvOGtPeV
 FV9aVtDVLvZGgw+e+eW0+HKb2DiZuQ98EwWNKsviL9Riip9f+ySy36z/pLLngrdbKVmXSG3tB1
 wE5L1QujuhYs67rGz1MM4TeAAAA
X-Change-ID: 20261214-camano-remoteproc-bd934f5861d8
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Luca Weiss <luca.weiss@fairphone.com>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org, 
 devicetree@vger.kernel.org, Aditya Choudhury <mail@inferno0230.in>
X-Mailer: b4 0.15.2
X-ZohoMailClient: External

Document the ADSP, CDSP, MPSS and WPSS Peripheral Authentication Services
on the Qualcomm Camano SoC (e.g. SM7550) and add driver data for the CDSP.

The ADSP falls back to SM8550 and the MPSS and WPSS fall back to Milos;
only the CDSP, which uses the MXC power domain instead of MX, needs its
own driver data.

Tested on the OnePlus Nord CE 4: the ADSP, CDSP, WPSS and MPSS all boot.

Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
---
Changes in v2:
- Add the Camano ADSP to the sm8550-pas allOf block that allows 6
  interrupts and 2 memory regions (Sashiko)
- Drop the dependency on the interconnect series, it was not needed and
  broke dt_binding_check for the DT bot (Rob)
- Link to v1: https://patch.msgid.link/20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in

---
Aditya Choudhury (3):
      dt-bindings: remoteproc: qcom,sm8550-pas: Add Camano ADSP
      dt-bindings: remoteproc: qcom,milos-pas: Add Camano CDSP, MPSS and WPSS
      remoteproc: qcom: pas: Add Camano CDSP support

 .../bindings/remoteproc/qcom,milos-pas.yaml        | 57 +++++++++++++++++-----
 .../bindings/remoteproc/qcom,sm8550-pas.yaml       |  2 +
 drivers/remoteproc/qcom_q6v5_pas.c                 | 21 ++++++++
 3 files changed, 67 insertions(+), 13 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-remoteproc-bd934f5861d8

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

