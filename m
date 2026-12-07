Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796664004;
	b=wXmu5jhiBB8YCPRMLZAr6cfeBjvIjS6t5davU1Ub0l0anYUU/2MltZvjq4tQs8yrfy3C
	 5G5VsSpKG9nwb0W8vKV2c9vUETuo4zz/B3U2L47QVkixGR44aU7bd6DBEGA2WyeMrrMDM
	 K0zLfIAW6YNPVEhV/tbU2HZT8OU1hF4VZ5y5H+3u2u0TnR9GEzq4anwkt9YkF5FWT8eL2
	 7fwniPPRINA+gMgWxPJXOsjh7Uj/Bst7YG30DM2Z6qU8lVpzT4jU88Ojzs2neKl72E+p8
	 atFimF3ZKBizvUKPemiwzwm6hgPZVKH3i1f4WM/kSeMlwKdn7tddR+MlblNM1cbKMlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796664004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZiogmC5tOv6UNj88xIPr9xlGD+sWjlAwlDz/PD4C3ws=;
	b=wtMUILaXkOvpouS1o4PWrplMdak+kG6ASb+8O/udZMLQdMZ4QJdIY1YoK/gSugiYdReW
	 q38gj2BxcPX7JJooT1X0W6c/h1Bfqe26cVXlNGMUDVa3EzBVuhptQwXg6EQ9UH0rcW7AX
	 pDP9qF+3goLEktSD09WP6eOVyHe3q01xlD3+VZk6ic2AUeXWpi7IyRv3QyDwuWKy98if4
	 dpvk0uJumYabVBcBXJT+pzdZQUOTJ9Y2K9ofbE8SroBlfQDq1OxPxeo+EJ3o1TwH2CyO8
	 p01u+B5+3En5b/bXyOEonVSA9Z54h/Ehp//QW29014ZXLFJmOtmeMWD2MosPEHgWY4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBtgOCgm;
	arc=none smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AACED606A33E
	for <linux-remoteproc@vger.kernel.org>; Mon,  7 Dec 2026 17:20:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AACED606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yBtgOCgm
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso2328709a12.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 07 Dec 2026 09:20:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796664003; x=1797268803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZiogmC5tOv6UNj88xIPr9xlGD+sWjlAwlDz/PD4C3ws=;
        b=yBtgOCgmdgi8XUG6CJZ0cJm/xAimGftsYYaZr6rGslHZtgLAiHBmm2xorTaHlw7fXz
         5BBwGSk7xxpT3Klch8u1cam7ybNfNb5wrvTVOYP+CGg/N+HNYKoQxUfLVFXNAaRew4Z+
         OkHDf5+TK5DFlEfyLsyFL3B50TeA1E/c2NTlUO2tRlk8Kkp9tNNKy1dTLooOgwV4sSxT
         n6pKgiPRyVWVS1g56Y19j/JbLBU298TIcGu0c4GqEL+Cabax3twutJvu7u3oOg68ouqq
         83UnS787fiPNEJYr4cN4keKIcOgBmuPzlL7k1GXICwJgpqIkIDpLi3XYKRgvZPBPDRRI
         JZHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796664003; x=1797268803;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZiogmC5tOv6UNj88xIPr9xlGD+sWjlAwlDz/PD4C3ws=;
        b=Xa28rAPIqnZOruALJW7hmCSETMwrgVM5IiD/x0SDBR/fxIIYDhyG4kFfjXnn16nHqX
         Dn0OD5vBGiMheacW8/DwxQBL0sCX6TeduMgPYBVDzlUXzVgfYAc7dBiRYfg4qPpnKXEP
         FFVFsAV9Eux1AWTgKtMsiykS8Hp+pYpm/A0uRSfljJNOU/OLsM0a6ub9j2op3hvScWnD
         jySwiDgWwlYOqMv1YcAeQt1GWVLDq1ldECOYVY6wy9poILdLExGRFEinpeoDcCCfVu8u
         iPGsnma129OP6CdtpFtFBjabjXYJs/ZjA2um3O9mGX2/OWrPOItp15fI5Dbq2irt9A5d
         jAWQ==
X-Forwarded-Encrypted: i=1; AL+hErGW8s9+cJPcdC2d3i695dVnhQ9BDAPeFJS+7fK4syXMTY22TrnpJ8BTlD8sX/vwQ/w73A5OhE+9eafeW77a/PH2@vger.kernel.org
X-Gm-Message-State: AB4q+uE+uZJaPgPHL+PaLGEJvxPttRS+sy1JlidxasaxAGJ6ScjkedX3
	v33aprcBm/LaYIwTKNy9t+iw7whLKnNoxyRVXjMlugTLyaZXXcVyjASy8AtqzAWfFTY=
X-Gm-Gg: AZFdTZfh6OG7ACu7uqyf2/3TB1MIxYisghY+kVzizpmnUt4SkFlmaxE6U8sshNDKQJ4
	pVH2GZJ2lR6gqMy2QDTOe1uKzw4ZT/9tEz3bz1CFsIqIT33/5m8jyGmmF+maPEDRE73y5tcWfJg
	ptf6FVP96iO4IaU9lfV+0w4f2lDTEiiHJ5XNxku+OrIKP+Ad32W1sRVEjsQJafoj28JA/jLJkuX
	5aMSxUhyhY5Y2LUg12LeHevtyKnphwBENtAjtKXymHa/S8qsiIHsY3dwBjl0rhIy0z5JEtUVAwE
	9ibugE/k2La48Ton0FGg3tgTKbGaLQYFmoyWrSQy1ZP2jqYIvTk4cl+nNztFQaN21+7+8Y/8KBE
	oYX3GzQmrG/2M+F81nebOE0Eo09MrkIRWb24lcvknC0s5QOHSF1XsoNawd9bB5Q9LNTEmi0CHd5
	YoaLOsxmdhDe0nemC0gDK2RaCs7TKaW1dxrmEEW1lPUiMo5GJ18bdo1dtqkjy6bAk9dJgGojY2e
	+sLEASnKk1tgYWlGPlNFdKk0/dQmovJ8i8moYTbYZ/Ht0Y0/QZowv5wYFlflOHFu25dplOmDusV
	y3x/AcZaAkgDqv7C7PTGlnmVPyMckgXhtcISDSijcATCZXa8qhYsmUuIDiIfWMMBO8nWoDnEdyC
	rNQE5wlSjFjin9xMfFlfqXKN7UuQzX/IczXYxR2JqJ5M=
X-Received: by 2002:a17:90b:2b8f:b0:3b5:67cd:80a7 with SMTP id 98e67ed59e1d1-3b5e0653b5fmr10155159a91.17.1796664002812;
        Mon, 07 Dec 2026 09:20:02 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2005-592e-19d3-d0b1-8e30-d4e5.dynamic-ip6.hinet.net. [2001:b011:2005:592e:19d3:d0b1:8e30:d4e5])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd54d15sm157168a91.16.2026.12.07.09.20.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:20:02 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>,
	Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-pm@vger.kernel.org,
	linux-remoteproc@vger.kernel.org
Subject: [PATCH] remoteproc: wkup_m3: Fix runtime PM usage counter leak in probe
Date: Tue,  8 Dec 2026 01:19:42 +0800
Message-Id: <20261207171942.59500-1-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

pm_runtime_get_sync() increments the usage counter even when it fails,
and the error path here does not drop it. Use pm_runtime_resume_and_get()
instead, which leaves the counter unchanged on failure.

Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
Found with a Coccinelle script that checks runtime PM get/put balance on
error paths. The patch was prepared with the help of an AI coding
assistant (Claude).

 drivers/remoteproc/wkup_m3_rproc.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/wkup_m3_rproc.c b/drivers/remoteproc/wkup_m3_rproc.c
index 2d5bfbefcacc5..82c7311b499a2 100644
--- a/drivers/remoteproc/wkup_m3_rproc.c
+++ b/drivers/remoteproc/wkup_m3_rproc.c
@@ -158,9 +158,9 @@ static int wkup_m3_rproc_probe(struct platform_device *pdev)
 	ret = devm_pm_runtime_enable(dev);
 	if (ret < 0)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");
-	ret = pm_runtime_get_sync(&pdev->dev);
+	ret = pm_runtime_resume_and_get(&pdev->dev);
 	if (ret < 0)
-		return dev_err_probe(dev, ret, "pm_runtime_get_sync() failed\n");
+		return dev_err_probe(dev, ret, "pm_runtime_resume_and_get() failed\n");
 	ret = devm_add_action_or_reset(dev, wkup_m3_rproc_pm_runtime_put, dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "failed to add disable pm devm action\n");
-- 
2.34.1

