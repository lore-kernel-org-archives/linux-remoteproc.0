Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797239857;
	b=l1tkQ3aBuMasf+h63370Vv2GwpYjufVHyfiWVw9ECCkrOQJx4oTVF3s9QOajet5vrn0o
	 aVx/tepKWB7wC3rq0BPdEp5YpcYy9q/hbEIptpTIC5qeaOAGbC1hDdAVccLVv/iYm6uhv
	 o5rTH7qX4OJQbYYhjc+V+lqkEHPtzUJZ+EeNSnfvkOD22E5HYM3XhIHlQOk+pBOg3XA1O
	 2W0CCy4tyWOA3jFQqr9vTe/SykT88sBfktSwgV6l1dUdaF2WEjWH0Lj16kw2Bf/Ifabuo
	 MTGYOxu7EQmQSv5WFtFDKl+s8JgbpzhZlfDA8Lj8D6Vb2ijrr+1CInFoijE/oHdw26w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239857;
	h=DMARC-Filter:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-ZohoMailClient;
	bh=9OPnohyXWTGEMn0apyDCMnju+7IdIUbwor+yWtx3MyI=;
	b=udRfYQoc4E/akQGOHFrarWSqw90kmafflyRu8wsEsIS3bTJ2qhGncwkZCE6pVgjTC+6O
	 dz1uHSSHhcw9OITbTvQlaJYTsk7DaISRpAOUu7rOFfLLo74VNpcbjet+nl7djoyelYE5E
	 /Vwr2TSDFNZQ934mRqQphgDSMbCV1dhdLPpFpjjegwYDYa/Dpdf87gR51wtirQhrXQiWA
	 culCJxcwe5pmwIrA91xSocIK3mCBpChowG7hl2efbwYqSvzsGCS/uecKqkugcfTFggCPX
	 gSgm3lj+iHHy+c9StDbJBEP7hQPHyxW7HPzGRscZbH8Sx6gsJxTibY7wrX9aVxKhJAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=inferno0230.in;
	spf=pass smtp.mailfrom=inferno0230.in;
	dkim=pass header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=VWMZOh6D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=103.117.158.53
Received: from sender-of-o53.zoho.in (sender-of-o53.zoho.in [103.117.158.53])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15076606B5AE;
	Mon, 14 Dec 2026 09:17:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15076606B5AE
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=inferno0230.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=inferno0230.in header.i=@inferno0230.in header.a=rsa-sha256 header.s=zmail header.b=VWMZOh6D
ARC-Seal: i=1; a=rsa-sha256; t=1797239837; cv=none; 
	d=zohomail.in; s=zohoarc; 
	b=HR+Yaj19OdWtlUAFKiFN/jXyC3g5lMva61hbPw/EG4j8l8kK7JcUyKxUpTR3ML+4SxjjPjG/rlOf0GQyKN59qp1ICinl+sI7RGlpCcUm6IaSfhJ0hO5i0Xjapm+N4yss5zcnf/x/Xf7htoB25dhLKo4fSySpRd67XGhFNFcTNcI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.in; s=zohoarc; 
	t=1797239837; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=9OPnohyXWTGEMn0apyDCMnju+7IdIUbwor+yWtx3MyI=; 
	b=czBGTQgkwGVEA1bKW0Dkw2cKvSO9nfLvTog5yhpYjO41AE5Q+vMuifT6+K8QXdTBIEz4a5VJ/CqqPSdlh5hvUfIVkWevOLTqP8I2/BDXFx0RE98OnniULldd0x57eubORHKuijCUg3/Ekx/XpCkXUFyHq8w8w7TJ0u/4L7+md6Y=
ARC-Authentication-Results: i=1; mx.zohomail.in;
	dkim=pass  header.i=inferno0230.in;
	spf=pass  smtp.mailfrom=mail@inferno0230.in;
	dmarc=pass header.from=<mail@inferno0230.in>
DKIM-Signature: a=rsa-sha256; b=VWMZOh6DddJFmtmIImnKZMFvg3S//yeXdugOmbGna7cPLCG0kTxXgsjKtBfkCreGnd3/W7Z/5STpaJFM/7imaevQBJhZpu6fk4c7GwE1Kb5/0zIe18yDJiQoIdG8HtOGBTfudTdyfVuYwdRb8DQOT0Cx1P9OYhEt791JsZsORoQ=; c=relaxed/relaxed; s=zmail; d=inferno0230.in; v=1; bh=9OPnohyXWTGEMn0apyDCMnju+7IdIUbwor+yWtx3MyI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.in with SMTPS id 1797239836642686.2858243039763;
	Mon, 14 Dec 2026 14:47:16 +0530 (IST)
From: Aditya Choudhury <mail@inferno0230.in>
Subject: [PATCH 0/3] remoteproc: qcom: pas: Add Camano remoteproc support
Date: Mon, 14 Dec 2026 09:17:08 +0000
Message-Id: <20261214-camano-remoteproc-v1-0-baa2d65934cd@inferno0230.in>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12OQW7CMBBFrxJ5XaOxHRInqhD3qFiMnRlwJdvUD
 qgS4u4Y6KrLJ/15826iUglUxdzdRKFrqCGnBuqjE/6E6UgyLI2FBj0orXrpMWLKslDMK51L9tI
 tk+l5awe1WNHuzoU4/L6cX4c314v7Jr8+RX+LQj+X9mx9z4TDStLnGMM6d+CRR2uYleFx7DVbN
 cA08uQInTXQUnA7WfNURaoVX5Vz9/k/Mngvr0qC9GAMGgSlEPYhMZWUQRvYhLQTh/v9Ae1FGLw
 HAQAA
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
Aditya Choudhury (3):
      dt-bindings: remoteproc: qcom,sm8550-pas: Add Camano ADSP
      dt-bindings: remoteproc: qcom,milos-pas: Add Camano CDSP, MPSS and WPSS
      remoteproc: qcom: pas: Add Camano CDSP support

 .../bindings/remoteproc/qcom,milos-pas.yaml        | 57 +++++++++++++++++-----
 .../bindings/remoteproc/qcom,sm8550-pas.yaml       |  1 +
 drivers/remoteproc/qcom_q6v5_pas.c                 | 21 ++++++++
 3 files changed, 66 insertions(+), 13 deletions(-)
---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261214-camano-remoteproc-bd934f5861d8
prerequisite-message-id: <20261214-camano-icc-v1-0-c033a3a011a0@inferno0230.in>
prerequisite-patch-id: 452041fc56228c23cbbb7c0db4a1782c6cdd8b37
prerequisite-patch-id: 801e2bc8e97312983014e014ab61d580ef269d52

Best regards,
--  
Aditya Choudhury <mail@inferno0230.in>

