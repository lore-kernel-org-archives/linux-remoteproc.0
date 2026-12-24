Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.48.77.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106593;
	b=BoJrwlWhU68zu409IFlRF9Me7gzD8zAKkZ9C0XzVB4CHikOJD+7zBDiHDF7jmaJ5cQrS
	 qs8rrNNBSAYLUYe4D30+xpunLmTPfXPr+HiOV99f4H60Mzn5Y0g7zZmYJTdQj8S2Er4kE
	 rjvlVOWJ+oSkN1mEHGUBU/IotTg8VebAmsCv9CER06r3poOEQpZ5WQIcqJQNGhdFYzJG9
	 sgyhGJj61RP4YnSREdfP3e6jU6oMkj7nXpVKSuUnMtmQeEpdMP3RGvgRHLJrfPA0wEcsj
	 Ox8Is78qd8rLdzpfWdJ8N7ukngcLMWL+8rm3C7elk7sqlwUcYOTH0OZAqWkjI0x227g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106593;
	h=DMARC-Filter:Content-Language:Content-Type:Content-Transfer-Encoding:
	 DKIM-Signature:Received:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 X-MS-Has-Attach:X-MS-TNEF-Correlator:x-originating-ip:MIME-Version;
	bh=qtzc0CnipWmdk0l09tOAwvm+2pwP3ENLPiIamd4uAsk=;
	b=lih14ofrf+qOlMfSVDb91t0GdtshxKfK+SPYVFwgXIwni9GL08+n++ilKNNJ+YanxqVF
	 2z0x8huc5ZOmIOkO5/7IAjbnNYj6NQFU/nX/E8B9qRzmk4+1LFemK1oRGM+i5+cxR5B4l
	 PtS+nleS3nIXqCr9yzRfNf9e3Ira2p+NK7vMoAgwMB7gV3NdojVZd75xIeoAvw2+Qaa8O
	 ml86glZe8KIcWqtso1fg+hA4k/yKVU79U4A7B/vlhSzVeT2fio9CzA2Mmfi4l6G41b62F
	 m4xQAPVMojse8Jnrz4HwXfi/dq6zINRflMKpU+HU3wNsv4/4Al7Pm9sAZeMPih6kyXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=prosoftsystems.ru;
	spf=pass smtp.mailfrom=prosoftsystems.ru;
	dkim=pass header.d=prosoftsystems.ru header.i=@prosoftsystems.ru header.a=rsa-sha256 header.s=ps header.b=nUMja3U5;
	arc=none smtp.remote-ip=46.48.77.131
Received: from mx.prosyst.ru (m2.prosoftsystems.ru [46.48.77.131])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B55FA606A31A
	for <linux-remoteproc@vger.kernel.org>; Thu, 24 Dec 2026 10:03:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B55FA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=prosoftsystems.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=prosoftsystems.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=prosoftsystems.ru header.i=@prosoftsystems.ru header.a=rsa-sha256 header.s=ps header.b=nUMja3U5
Content-Language: ru-RU
Content-Type: text/plain; charset="koi8-r"
Content-Transfer-Encoding: quoted-printable
DKIM-Signature: v=1; a=rsa-sha256; d=prosoftsystems.ru; s=ps;
	c=relaxed/relaxed; t=1798106581; h=from:to:date:message-id:subject;
	bh=qtzc0CnipWmdk0l09tOAwvm+2pwP3ENLPiIamd4uAsk=;
	b=nUMja3U52w42M5Lq7ahGd1BvH6XmA5u0N4/VQTY0CBOaq1YrIF0XZ/UtrTpXyDMvRcs1e/ag3zx
	sKJ0fT2Ed8Ch21P648Z0BsgKFRgCGav3vKhxV8bybpWJLB0bj5iL6dR/H09WOYYAfBAyjky5tEYcg
	6DtrrkTZHU331RLHisJBk4/tybum4H1CIiXTYIjqvt7a3uOvhv0n3fNGH49uRMlWX1a4quwDAdapo
	OwEwpEi1G/boe7axrZRZromWItjP0MzBiZhJHLwIbH6L55BzAW0ngsPrUrUzLw78PQpJuEoQxLNwQ
	okqML53jIwjJP9cOqa5xFEy1FiSBlpyvq3mA==
Received: from ECHO-3.prosoft.ural.ru (172.25.100.229) by mx.prosoftsystems.ru
 (172.21.240.33) with Microsoft SMTP Server (TLS) id 15.1.396.30; Thu, 24 Dec
 2026 15:03:01 +0500
Received: from echo-2.prosoft.ural.ru (172.21.245.22) by
 ECHO-3.prosoft.ural.ru (172.25.100.229) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.1748.39; Thu, 24 Dec 2026 15:03:01 +0500
Received: from echo-2.prosoft.ural.ru ([::1]) by echo-2.prosoft.ural.ru
 ([fe80::1eca:770d:840b:fea3%17]) with mapi id 15.02.1748.039; Thu, 24 Dec
 2026 15:03:01 +0500
From: =?koi8-r?B?9sHNwsHLycXXIPLBxMnKIPLJy8HSxMnOz9fJ3g==?=
	<r.zhambakiev@prosoftsystems.ru>
To: Bjorn Andersson <andersson@kernel.org>
CC: =?koi8-r?B?9sHNwsHLycXXIPLBxMnKIPLJy8HSxMnOz9fJ3g==?=
	<r.zhambakiev@prosoftsystems.ru>, Mathieu Poirier
	<mathieu.poirier@linaro.org>, "linux-remoteproc@vger.kernel.org"
	<linux-remoteproc@vger.kernel.org>, "lvc-project@linuxtesting.org"
	<lvc-project@linuxtesting.org>
Subject: [PATCH] remoteproc: use sysfs_emit() in sysfs show functions
Thread-Topic: [PATCH] remoteproc: use sysfs_emit() in sysfs show functions
Thread-Index: AQHdk431UZB47lrjI06xhQGYLkPzVQ==
Date: Thu, 24 Dec 2026 10:03:01 +0000
Message-ID: <20261224100204.67397-1-r.zhambakiev@prosoftsystems.ru>
Accept-Language: ru-RU, en-US
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

From: Radiy Zhambakiev <r.zhambakiev@prosoftsystems.ru>

In firmware_show() firmware name of PAGE_SIZE bytes (4096) without
a trailing newline could write 1 byte past the end of the sysfs buffer.

Replace sprintf() with sysfs_emit() in firmware_show(), do the same in
state_show(), and name_show() for consistency as other functions already
use it.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Signed-off-by: Radiy Zhambakiev <r.zhambakiev@prosoftsystems.ru>
---
 drivers/remoteproc/remoteproc_sysfs.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/remoteproc/remoteproc_sysfs.c b/drivers/remoteproc/rem=
oteproc_sysfs.c
index c37736ff4acc..28cbb1b5c40b 100644
--- a/drivers/remoteproc/remoteproc_sysfs.c
+++ b/drivers/remoteproc/remoteproc_sysfs.c
@@ -143,7 +143,7 @@ static ssize_t firmware_show(struct device *dev, struct=
 device_attribute *attr,
 	if (rproc->state =3D=3D RPROC_ATTACHED)
 		firmware =3D "unknown";
=20
-	return sprintf(buf, "%s\n", firmware);
+	return sysfs_emit(buf, "%s\n", firmware);
 }
=20
 /* Change firmware name via sysfs */
@@ -182,7 +182,7 @@ static ssize_t state_show(struct device *dev, struct de=
vice_attribute *attr,
 	unsigned int state;
=20
 	state =3D rproc->state > RPROC_LAST ? RPROC_LAST : rproc->state;
-	return sprintf(buf, "%s\n", rproc_state_string[state]);
+	return sysfs_emit(buf, "%s\n", rproc_state_string[state]);
 }
=20
 /* Change remote processor state via sysfs */
@@ -215,7 +215,7 @@ static ssize_t name_show(struct device *dev, struct dev=
ice_attribute *attr,
 {
 	struct rproc *rproc =3D to_rproc(dev);
=20
-	return sprintf(buf, "%s\n", rproc->name);
+	return sysfs_emit(buf, "%s\n", rproc->name);
 }
 static DEVICE_ATTR_RO(name);
=20
--=20
2.53.0
