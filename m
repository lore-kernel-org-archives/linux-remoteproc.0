Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796327601;
	b=QrOzS54Sze8HXJGrJq3+UtxLczW4RDYF5mtUVGw7pWfg7LN+A26XRnhzzHQL2gKKcZ7z
	 GQQVS6uZJ4bPrtKsCNdvks0IMjffs2VCZAFAo+MGfXniTaSUK3Msl8NpdsGxQhH+y8FOW
	 Vpcbd702JVMBTQSVaknjEl65EtfdUgZLO1nRv2T/wGP7V/ootOb/dHRKv25ynbt2ziC9t
	 MfszV3Qg3PyLXWI8ALWeLzfv23kErVkZ088SNYkU0HMMt9Mw8/TaeI/QBt5YwOi87DIU0
	 LLeEix56mQV8mw2PP6yAErliR3SwRp0vkRVUygzdmjtaKkLmXQdUMyTzc6JI4JMpYKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796327601;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=k9ZDdbz3RJlXEweisfqbfhBBIWmkq+eDOwn0jPis9xM=;
	b=aqdQaNSUCbmto+j7xIobxfYSQzOyRdzFhU994M0VGV1/G8tDOAQC5UusCasHk7dIG/Ks
	 5GSjTTMwb+Up6WcJmpf53SsCL8MqUxK6L62g6ZgKDWufpVOzoGP05IjqVyAcSe1tS5NsX
	 Br1i26jbytotxLRLBg7/KsGsgqKUwFFRGdu38AJJ5djfL7UVCC7ucb2Sg40O3nFD1OpgM
	 bG2vVqAQf07il/J2KkgY8DIBeSpnjmWOPzhNR6p8O1Y6HHGgwfjyD0M0ZYoJ35uGAuIKn
	 rTZ+SxhinQFc0rw1CuUYecRWvxe5xdqvyylI3zZS0ywBDzeiVe/vrvM+AX6FL2x9ECw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltqh4etK;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF81C606A322;
	Thu,  3 Dec 2026 19:53:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ltqh4etK
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796327601;
	b=a4jvWC/xyHvoBIT0Jfg929ueyVmUGOPrG3NdJd0y8MAVDS9MRHUiOEiwUImoAr+AT8ze
	 /Q2/+Z7qssXj9OvTVG++KmO0ephJajde4pw9FSxam0Rm13p2scRZc+9DK3RfWQnxm+SW+
	 tz+RFiikrLzQEfKZjD9KOmnQtXriF/YRd7rzIEzfIRAdqF+NrYIm/f4PsXlAkfaP4/Giu
	 d7hyy8hVJD1P0ZovnV9wBEIg2WoMcU6UjZ8uvDvXTDtpighk9HpYsBmD0RkTCsjtVMNUe
	 dBI7FRHmb9xtbWpDw2vaT8SUie76JqRyS4JGroAkZzZRbLeCFOOTSbfXMQDH7uzNWFw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796327601;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=k9ZDdbz3RJlXEweisfqbfhBBIWmkq+eDOwn0jPis9xM=;
	b=BeFBYs8VNVP4WizNPouuEEznMeSAMgztA018jDmiHoog95ps746MDIAxTEXDdqDhN8Yp
	 YUPwaOJvaf27qPGt/9kZBHtu4n9x6aIs/geQcw61JzS/Q2bXYh7fu6urj3/SsmOs60b+k
	 +fj+Md7VKht0liIVagRKsX6ZIHOJZEc1PF09mGpC8Vy3GvGmooNXnp7cHAPXogg+xh9sY
	 +EEz8uw6UvaH2FZt+L8F64y4brxyZDD/kYuSoayXRtJUMPSKwp6dyjK0s5kJQBxfyyHmO
	 SG8E8aqOB95y/Er0Iq84iZdVnKICB0PdZxOyAY+XjsKLKWawCGCss3CODEzP469bWnw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 987131F000CE;
	Thu,  3 Dec 2026 19:53:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796327601;
	bh=k9ZDdbz3RJlXEweisfqbfhBBIWmkq+eDOwn0jPis9xM=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ltqh4etKR1MTnOUmloIDGWv9cXLjbYTO7boqzlE2GjxQFX5nLPFdlcLrkENRXVN1R
	 hSh4CTULhHfTbVGUWIKp8+mGwmYlvYoAjgsfoHgSe7ptWOlU98uI0rtDsevSf+md0u
	 C8DcfSheJuA/9BzlrHsjozsdjWXra4l21LW57g14ySCPKUU7O9aIT6L3cXg69G56y8
	 CREBxdcpEonTNabRsN7wNXeeFBtn1oVUsgAm8UBRcP6AqwAtTQ5BJG/mQu0U+2ik65
	 kuJUjMDDgHANNYypj9rMsni/4g9N8oi2vIeJPFxIhOYO8Of7RR0HbnA05kYXfQ/z3O
	 boUjY0XbS+stQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E99834FAD5;
	Thu,  3 Dec 2026 19:53:19 +0000 (UTC)
From: David Heidelberg via B4 Relay <devnull+david.ixit.cz@kernel.org>
Subject: [PATCH v4 0/3] Add modemsmem for Google phones
Date: Thu, 03 Dec 2026 20:53:15 +0100
Message-Id: <20261203-modemsmem-v4-0-49279fa61909@ixit.cz>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WOzQ6CMBAGX4X0bE3/KOLJ9zAeaLtITQDTYoMS3
 t0WE5VEj18yM7sT8uAseLTPJuQgWG/7Lg6xyZBuqu4M2Jq4ESNMkpJI3PYGWt9Ci8uKGk1JQep
 CochfHdR2XFrH02v7m7qAHlIgEY31Q+/uy7FAE/erGygmuOKSC5XnfCfowY522OoHStXA/nose
 t9PrT3+9iilK49HjwlQugAjQZUfb57nJyziKXsiAQAA
X-Change-ID: 20260906-modemsmem-9a1dc1070f7b
To: Bjorn Andersson <andersson@kernel.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Sibi Sankar <sibi.sankar@oss.qualcomm.com>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Miro Mraz <mraz.miro@seznam.cz>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Richard Acayan <mailingradian@gmail.com>, linux-arm-msm@vger.kernel.org, 
 linux-remoteproc@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, phone-devel@vger.kernel.org, 
 David Heidelberg <david@ixit.cz>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2097; i=david@ixit.cz;
 h=from:subject:message-id;
 bh=sWI8N4JqbimC93C7rZLoN+RPey6XzDsRjtxpbTZpEkc=;
 b=owEBbQKS/ZANAwAIAWACP8TTSSByAcsmYgBrEcitl8IvdPfTal75M/LGgtOq0EHAqC4w5S82n
 92qdOWhm/OJAjMEAAEIAB0WIQTXegnP7twrvVOnBHRgAj/E00kgcgUCaxHIrQAKCRBgAj/E00kg
 clcyD/9WjnJgjqECGyl5nE7En7rqSB6+ADQ2Fz8W0oFbagr+ZKx98GF+2PYL7un5Q4PdqhIxrgP
 59VPqOBsfoZIEZZPgEyjwApZX9siLn6NargFLk+PCku/RiaY0dD8jCFpKqM7f2OgLJR83sOV1qS
 WO8qpxjxCpt+dQnuD0ehqYqePdEk+cO9GIt0/pgQWVdan0vX/FGl+etR8urtTSO2p8A7cUW9xAH
 Z1IDXwnezyqTYUy5dYo54pIBhn3TUoaLW+HR73KNZo9eXV3aomPg+iRF3qCQijNwqN4kOFF9hVV
 hUGQof1meVuJ8qMhMprygxKRakMMFbX/L+87YiDyENe6uRDq1AC3RKX1d+04ha6EsRj0zhe5NNX
 GVwL/RTgyBKWASj8bwuvs/qeLA6pLCbZo17XDlFsx0o65VmmFSEHeM8Pg9Qe6iVouzReN9nw0dZ
 jHoWMJZxzRbrBTvgA+07pz5Ngeps4hHt0SacYbDLShyXoXC8qBpCf5Y0/s1XuaytXKNJMx7D7gs
 7FZlPjsbHz7jqF9Gef5Ts7TkxwQ4+F1S6lifAnm+8+OzRD9dPwIZr1uTbrtl6t/nPKR/QWHDc2c
 tP7PNjXZA+RuT0rUzrSGwyAgX67Z6Vh6XDdE6PdJpVFVZxGQ+OArJU5lSmTbkHUH4QpRuC2yRso
 7O/g8hUTtAKl3yg==
X-Developer-Key: i=david@ixit.cz; a=openpgp;
 fpr=D77A09CFEEDC2BBD53A7047460023FC4D3492072
X-Endpoint-Received: by B4 Relay for david@ixit.cz/default with auth_id=355
X-Original-From: David Heidelberg <david@ixit.cz>
Reply-To: david@ixit.cz

The modem on the Pixel 3 family will not come up without the SoC
information Google's downstream kernel publishes in SMEM item 134.
This is the upstream version, modelled per review feedback as a
property of the modem remoteproc node rather than a standalone node
and driver.

This replaces the standalone drivers/soc/qcom/modemsmem driver from
the previous revision: per review feedback the requirement is better
modelled as a property of the modem remoteproc node, with the
conditional snippet in the remoteproc driver.

Changes in v4:
- Replace dev_err_probe() with dev_err() in q6v5_socinfo_publish(), as
  it runs from q6v5_start() rather than probe. (Konrad)
- Validate SMEM item sizes returned by qcom_smem_get() for both socinfo
  and SMEM_ID_VENDOR0. (Konrad)
- Drop alignment padding around '=' in struct modem_smem_info
  initializer. (Konrad)
- Pick up Reviewed-by tags.
- Link to v3: https://patch.msgid.link/20261116-modemsmem-v3-0-24ebc7ed6eb9@ixit.cz

Changes in v3:
- Represent the requirement as a "google,require-socinfo" property on
  the MSS remoteproc node instead of a standalone node and driver.
  (Bjorn)
- Move the SMEM publish code into the qcom_q6v5_mss remoteproc driver,
  gated by the property. (Bjorn)
- Hard-code SMEM item id 134, no qcom,smem-id property. (Bjorn, Konrad)
- Drop the RFC prefix.
- Link to v1: https://patch.msgid.link/20260906-modemsmem-v1-0-a3634b553841@ixit.cz
    

---
David Heidelberg (3):
      dt-bindings: remoteproc: qcom,msm8996-mss-pil: Document google,require-socinfo
      remoteproc: qcom_q6v5_mss: Publish socinfo for Pixel modems
      arm64: dts: qcom: sdm845-google: Require modem socinfo

 .../bindings/remoteproc/qcom,msm8996-mss-pil.yaml  |  9 +++
 arch/arm64/boot/dts/qcom/sdm845-google-common.dtsi |  2 +
 drivers/remoteproc/qcom_q6v5_mss.c                 | 93 ++++++++++++++++++++++
 3 files changed, 104 insertions(+)
---
base-commit: 909ef7a9a30fa139e69e555e3606680f5cca7726
change-id: 20260906-modemsmem-9a1dc1070f7b

Best regards,
--  
David Heidelberg <david@ixit.cz>


