Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797428666;
	b=gplewEMIXtOjwOnfDQjCi61maLkyl4a1XYXttrZHMXA9rkPNRuGXu3gSUqZO4W/44dvr
	 Q/44yyVjuBDfYHAzlfgS2e2oFD2FEfg6GrmgbPv/+m7ByF7U2UJDQ9jYhooPf04D2T/mb
	 2L9VnM0/TVF7T5B+osoWxuUiNGN/NYOQ8s75UGzxVP7DE+Yve6ajU5f+B/iRx01KN5dBa
	 CFGKiKqDmSl8pLjR3SvYr2Lj7Lmyjm6meAK1rTjrNJufdj0jBICDnhSEXeQ2DPgRdbk41
	 C867U50Vg/YapY674IglV09ShyVldWxTlMpabREdfcnTzwnpmwgrL/v4N31/c+ouP0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797428666;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 Feedback-ID:X-Pm-Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=00ECIbZXnOxdyGs5wULEJ36G0wSlaj0Bwck/e3QjVO8=;
	b=ZRGioTZuYGdDjtevRWfrXb7q90IVHl79wmTCw+93xoyPBKU2Xk3xV5/nUBvPGFFwSt6O
	 /vEsWy2DAXkMmqyDj/LCR9Xm6odbYlXuXNlww3jw19GrC9VZhJML4yud1E1pbykJkYg/P
	 sMbBtg+FYLOYgby+B0lvSbd6v2PqX/gP2SAE5AeDzkgMNWNwbppAVWaDt06QY+fdXOR6G
	 vrpNj5g8r6ARKy3ic7jzaDLhF8tUrWMR/H7Z+ERb9OrxmWRcf89awV4CipQjgfx3ZRnEe
	 5/i0MGZFf4XDIYVpscU15gA+cHDacaFrXAToqrprEM/9wdKjNwmgxvROJp5dGKmYywg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=proton.me;
	spf=pass smtp.mailfrom=proton.me;
	dkim=pass header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zwHXOZAP;
	arc=none smtp.remote-ip=79.135.106.96
Received: from mail-10696.protonmail.ch (mail-10696.protonmail.ch [79.135.106.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2024E606A320
	for <linux-remoteproc@vger.kernel.org>; Wed, 16 Dec 2026 13:44:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2024E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=proton.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=proton.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=proton.me header.i=@proton.me header.a=rsa-sha256 header.s=protonmail2 header.b=zwHXOZAP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=proton.me;
	s=protonmail2; t=1797428663; x=1797687863;
	bh=00ECIbZXnOxdyGs5wULEJ36G0wSlaj0Bwck/e3QjVO8=;
	h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
	 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
	b=zwHXOZAPbFHSnbpB1gCjnfy1b/1rdD8Wk374VUiXQ0v5cPoRZGkLYRW5MhrSErbG7
	 JKrAhPWjJmQs6ElTAypA6pVDuQfrxgIBKTLso6JU1KlWqclgUidnCK96J17wbjmhJB
	 bf0M3tCskdk0ARgemoIbyBI5qZz603Oc7DD2g6wSw2n45zuBrUxCnjlDIZiKxPI8ZJ
	 69IN/w5YVg+3oIgu9lEU+Smcg42rkcgxuqSRttWmlW/6dyIsfjGFZcRX87f7+U8DNL
	 yoRpYnO8yqtRcpIpE5qYuSw0vgt2kfGEHfzzw1ury+jiHTo3esGjUMM1WSSBh5yObc
	 AcXdiqXpqpoDQ==
Date: Wed, 16 Dec 2026 13:44:15 +0000
To: Bjorn Andersson <andersson@kernel.org>
From: Minwoo Choi <binast.c@proton.me>
Cc: Mathieu Poirier <mathieu.poirier@linaro.org>, "linux-remoteproc@vger.kernel.org" <linux-remoteproc@vger.kernel.org>, Andrew Davis <afd@ti.com>
Subject: [PATCH] remoteproc: wkup_m3: balance runtime PM usage on resume failure
Message-ID: <vCm3c3PtZx1DmKxxCmovlKZo26k6O-mtPsRxS5tEZA0FM8Y-vrMajdOeK7RbQzq7t299tCrxMNHLOWzDyWTV8f2iaghcLByFRoVbQFhwSx4=@proton.me>
Feedback-ID: 240701770:user:proton
X-Pm-Message-ID: a26af6760e08c843169020c949ce0641538f9094
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

pm_runtime_get_sync() increments the usage counter even when resuming
the device fails. The probe returns immediately on that error, before
registering its managed put action, leaving the usage count elevated.

Use pm_runtime_resume_and_get(), which drops the usage reference on
failure. A KUnit reproducer forces the runtime resume callback to
return -EIO: the count rises from 0 to 1 before this change and stays
at 0 afterward. Update the error message to name the called helper.

OpenAI Codex assisted with source analysis, code and commit-message
drafting, and KUnit test preparation. KUnit was run in QEMU.

Fixes: 642f8c01e31d ("remoteproc: wkup_m3: Use devm action to call PM runti=
me put sync")

Signed-off-by: Minwoo Choi <binast.c@proton.me>
---
 drivers/remoteproc/wkup_m3_rproc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/wkup_m3_rproc.c b/drivers/remoteproc/wkup_m=
3_rproc.c
index 2d5bfbefcacc5b747e370e5f3e5ae47e0f213deb..031533678a546214c000ac6dd4d=
6442cc0cfaf0f 100644
--- a/drivers/remoteproc/wkup_m3_rproc.c
+++ b/drivers/remoteproc/wkup_m3_rproc.c
@@ -158,9 +158,9 @@ static int wkup_m3_rproc_probe(struct platform_device *=
pdev)
 =09ret =3D devm_pm_runtime_enable(dev);
 =09if (ret < 0)
 =09=09return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");
-=09ret =3D pm_runtime_get_sync(&pdev->dev);
+=09ret =3D pm_runtime_resume_and_get(dev);
 =09if (ret < 0)
-=09=09return dev_err_probe(dev, ret, "pm_runtime_get_sync() failed\n");
+=09=09return dev_err_probe(dev, ret, "pm_runtime_resume_and_get() failed\n=
");
 =09ret =3D devm_add_action_or_reset(dev, wkup_m3_rproc_pm_runtime_put, dev=
);
 =09if (ret)
 =09=09return dev_err_probe(dev, ret, "failed to add disable pm devm action=
\n");

base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
--=20
2.54.0 (Apple Git-157)


