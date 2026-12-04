Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381276;
	b=jJlamzfiK8SnXokZRwjtAz+F2JhmpS12H0Uqtm3jXJlvzYyl6BU3PizlLY8SEra9MBwt
	 uqrg5v14pLtgK8PGGm3R4YVkVRR5qCLBqdEocikDxnDK3qPmNiCkzXl2vXjHkwGSHHbqq
	 7n/GYyYdbPqwdxqBZc0r5PwecuRqovQ3EY5L1vv0w2ygYLlBpogiGLnB8tPhIjogfi6ja
	 QpI0BBoR3vMvGR/s+SXwu7djcnARmsG0NBJmLIGTReZF3xYvA+z5BNtio7j2+vF1pn73e
	 ZpBXBH0hXJpCaMc/A8sQTyWiYZmDNJWFR83VHB0UsoKAmWSjVC1yhQ7KSn0aTq6Ai/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381276;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=goPpj+tPUAl5wzg8Px9gzXbqovti9+6fZHcsbMaGGEs=;
	b=osCdfVfN7Y1jV2itQ3pOyzxrg3QsV688gb2Iw6yJpsQteI0OaMqozU07992/PkkYREcS
	 PN8gDr9lHo0G3XHS2cd3o8yPgRbtC9oCjrXZHHrjOhjB2D/eZBVh66cyxw22y/87vIJ/3
	 35byJ3STUnOFaRObofDTxDSQOBv73jtnLhOD/dEoh+kkbtETUKD5ueqRXGYxQEiaTV+8z
	 5QHX8VyGJ73SnPqQF66TFKcIGuKDOAme/tkhONDQZreN/wd4koVv4IlMaWQkzq9JIkZMX
	 S4oPeXHasbq3fu0oPHHVv7YBEmTwEFgKQaL0r/IZxHCXiMeCqOtAgN2nnrfsO184RRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hJRokYqf;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C388606A6B0
	for <linux-remoteproc@vger.kernel.org>; Fri,  4 Dec 2026 10:47:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C388606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=hJRokYqf
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-491f34b4e0fso330371f8f.2
        for <linux-remoteproc@vger.kernel.org>; Fri, 04 Dec 2026 02:47:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796381274; x=1796986074; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=goPpj+tPUAl5wzg8Px9gzXbqovti9+6fZHcsbMaGGEs=;
        b=hJRokYqfFgdo99yYzo8MGc3WM44NWFNc3Xwxd510B7I66Kq9atTPf5T/2ERONQAijt
         GVnEa1dypTJy5eYyUeKihLXq4YmAaCof5wnilO7D4uFk1sdJ813RVTsyO6M/c+yRevKr
         vFxzqLV/t8/AxNLkWJlwhZfqmbzN0IO21DSIlatoRUWXi9Eri/Jik7AJNXZMrQxELqzL
         4d5x2+zie3T2y9FYNM2Ahs+HnKleRKdfSC2gRF3jPKAp0uHH6vLXlzjfVWZasz15Hy2Y
         uq1YMOAaEhkOQ04vWYgIEJl6U4yPAJNiqvm27H3e1+pMbimAgM1AFj/n9jEWNINr6pMm
         v4Yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796381274; x=1796986074;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=goPpj+tPUAl5wzg8Px9gzXbqovti9+6fZHcsbMaGGEs=;
        b=DRg5smCQcY/n843UGPQRU/B1fgrzPFLMLz4xG4UpuVlCaaDZ3E8b1xqDRZbyXisMX2
         F1X/ej8CHp0KdN7B9iyWFfOXaD5flMN7Fd/c3eS3pGfOW6uguYU8VKbR+qeSKYMazXTQ
         s+9dt1CJypz0NATP2+bivNNyoERVkaGCC11OcIVWAd59wh0NlQ8KAruQ0frtyCH1NbNP
         hswJyGL7Dpk96eUyyX2D90CfLNY5z4F1jL4vsD4JbfMQzsKtLknit5tg2QK+ebiRgJ75
         +yTkYZWd01LezSKkaaOInh6t73JHwJXoNi+T7AeIH8jIGaZsXw2AfHoMgFvdd+LiCC6w
         rDgQ==
X-Forwarded-Encrypted: i=1; AL+hErHxjqx1HfNAxU33BNtJYC17Ou2z71Ar7agvy7586HV92kzCmHZyF2K/RmbMuCcvue/Cr+bLxeNupd94DqkxIdAJ@vger.kernel.org
X-Gm-Message-State: APuU4Z8u0aCVAc6yjA3xhAOFW9ciIGK6ozsKFgPCfd3uNA3Ru2vbFjVK
	xSLejZXiJ6MeajMcD4NVdqs2dQW/h0ADvCU+R1IO09B0Iu04SKZ5WoJCIk3dxqPJdZk=
X-Gm-Gg: AZFdTZfxCOZwWrpUUztAFh+pWK/hd4XkDMmRAfS08hCgB5CfRxdJHkbeFKh223oey+g
	aw3LVyn9KBL0kOMLgfRsr47KqVzQ3MgvNE49VYvXYbPbpubc8KGj2LC8DKPlNyqk4WhSk0akgc2
	E6K42X3JgxTqpcEPTVUW6g9Y0TaDqls7tTcH4TY/sGur+TsPmZRkQI8jcpa5T/1+WCLfrzfohIq
	j9pDjt0v3mC+1RN2jYmcKS1tcP/+j+CerV13PO294aN+K8ajVx3r4GfWstQ3GAE5lH1FNsaliog
	5AgqsondZHPt4Hw7+rDT3jvmqVK4V9D2NGMiSo1RGM+x9b2WbX4auv0hg3aBgd4n16GggDR86wD
	+ZXzYXBloMBl+4mILzEt1C55RTyjvt6BD78NEJzv1OaDWEio+QYUbuvdFPRZNfw48c8pJy8Lels
	uPGFRYlSgPQW7M8qEQtOv4NQoy7cA9hbCyj3UGL/t3Kt1KwYLcc54DIhlN2gjUo37QEsrinz8BX
	Ne6b3WbJPFujsPffDJo2TXldtkAM4Yrp1qG1qKlSzR7igarrmOkpuVkbuEr7rDGJdChnqLXzlfC
	ht3uhjcRUFy6Gw+bMSb2LvFm4fxp1HG8Jh0EhvrCTD0KI5omw78UG5youWKzSdOZ17JZzbr2e9+
	UoNWeCi2tODR7fZlk
X-Received: by 2002:a05:6000:2411:b0:4a9:b6e8:7c6 with SMTP id ffacd0b85a97d-4d1e291c3bdmr3426532f8f.8.1796381274495;
        Fri, 04 Dec 2026 02:47:54 -0800 (PST)
Received: from localhost (p200300f65f125a08416a865ccfdfa883.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:416a:865c:cfdf:a883])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4d16e1a604csm3742168f8f.4.2026.12.04.02.47.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:47:54 -0800 (PST)
From: =?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Danilo Krummrich <dakr@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	linux-remoteproc@vger.kernel.org
Subject: [PATCH v3 03/11] remoteproc: Allow untainted use of driver_override
Date: Fri,  4 Dec 2026 11:47:21 +0100
Message-ID:  <7d91c66cfd1ff1d8a1f98443133b52e96d3a4b57.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
X-Developer-Signature: v=1; a=openpgp-sha256; l=1288; i=u.kleine-koenig@baylibre.com; h=from:subject:message-id; bh=O/KmqKQxuzQN+xTqUTN8b60WNtwgTGseoTex8fhPZW0=; b=owEBbQGS/pANAwAKAY+A+1h9Ev5OAcsmYgBrEpo92xHomeKcpMYN1kUTi0x0wIr7iJfw6cctu YHRPr/krqqJATMEAAEKAB0WIQQ/gaxpOnoeWYmt/tOPgPtYfRL+TgUCaxKaPQAKCRCPgPtYfRL+ TqGQCACfCTtGUgiCbWHVygVpUICwe5TwdPdfbLbVk1hnkDB72+LYL4TI1sPuD4XBn2/9Fjs9G3C YocSDiTIpKc0+yID/BkfzXxrcLkDeOJ/jBVgnqrZ2BQzNli4XaTRh3UMOT4G3j1FLT96hHav28c QoBRSIujpchdDfNIws8l3+ohnsmXaUMNeTygENauNz3Ei6xmfIiQTpF+f7NByBpXDMOuQImrFE7 BhJQrKWNiFMM+HPi30F086E6/ZU5G3wWYYFg7PBvE2DAKTw6SFmY6gWSGHB03IAa4WcUufE4Drp TnFK+HWKae+naB8MvYWWffScv6nHsvWV4c2oKNp+hfSMC2+v
X-Developer-Key: i=u.kleine-koenig@baylibre.com; a=openpgp; fpr=0D2511F322BFAB1C1580266BE2DCDD9132669BD6
Content-Transfer-Encoding: 8bit

The two drivers are expected to be bound to devices using a driver
override. (See the respective use of device_set_driver_override()) and
so should be allowed to match via that mechanism.

Reviewed-by: Mathieu Poirier <mathieu.poirier@linaro.org>
Signed-off-by: Uwe Kleine-König <u.kleine-koenig@baylibre.com>
---
 drivers/rpmsg/rpmsg_ctrl.c | 1 +
 drivers/rpmsg/rpmsg_ns.c   | 5 ++++-
 2 files changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/rpmsg/rpmsg_ctrl.c b/drivers/rpmsg/rpmsg_ctrl.c
index 5c19188d0294..79ae495c9c07 100644
--- a/drivers/rpmsg/rpmsg_ctrl.c
+++ b/drivers/rpmsg/rpmsg_ctrl.c
@@ -210,6 +210,7 @@ static struct rpmsg_driver rpmsg_ctrldev_driver = {
 	.remove = rpmsg_ctrldev_remove,
 	.drv = {
 		.name = "rpmsg_ctrl",
+		.support_driver_override = true,
 	},
 };
 
diff --git a/drivers/rpmsg/rpmsg_ns.c b/drivers/rpmsg/rpmsg_ns.c
index bde8c8d433e0..820dabbc9500 100644
--- a/drivers/rpmsg/rpmsg_ns.c
+++ b/drivers/rpmsg/rpmsg_ns.c
@@ -96,7 +96,10 @@ static int rpmsg_ns_probe(struct rpmsg_device *rpdev)
 }
 
 static struct rpmsg_driver rpmsg_ns_driver = {
-	.drv.name = KBUILD_MODNAME,
+	.drv = {
+		.name = KBUILD_MODNAME,
+		.support_driver_override = true,
+	},
 	.probe = rpmsg_ns_probe,
 };
 
-- 
2.47.3

