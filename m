Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040885;
	b=hIBmF3mMqa7t2Fdh9B3CYpIeQMilQ0K82dD6lWuqPw1UpPN5KVD2yUnrx1G90SJht7j6
	 gqbsdNhWBs5ZjjsIIW9e67o2GnlgUvPacyirS6K/HTyAlFK0i6rwaMex2etziSSieyFuX
	 HczWssl+j6ulOQGWGb/APJnxhJb+saCWdsy4sQISxOp3+1uBcUTU44PlCq/tgKcFTGNHz
	 GnMnjzQUwWtQndZce7uDLABvbvdtclJmMskVD2mOXWRR8irO+XrpM7UNV71CJd+i5Q9UO
	 ZzZyCzwyH6qnQvJpam9Yf1rqqWuHC0VzzePE6adH4wYf8EHE+AV30YL5Nn6M1fyQTGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040885;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=;
	b=zLgcxnZD0NxnPcQ7Km2S7XilTQHH9Z48f8B00GLHML6anQDgtty6+apuYOQZJEZkTGuE
	 cEmybErXwM5/ItThs4apk680uH1Fgg7DFR4C74YBGXlwxxvLKa31I02rbfSyoFz2OD1hp
	 20/QKTbWtdIz2CEjkMTOIiaqVmAvE4RozDjIpaV+uNE0umyckLzfQAtJW1twZUaGxPr1z
	 vSH/JKU7Isc6TGG6kfcp4G5TvKlZrCHurx+/fBW2qbtL2w6OvM25ykg/bDPjcbJwaGSVf
	 6CytJvds+8zzwGkzcFB/qdNW9VTyLAo7l7ejrN9vakkgAu+7aiFYA2P7WAzzKBmbQ+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBVdu0Sj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxZZC5tv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 002BB606A327
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 002BB606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TBVdu0Sj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XxZZC5tv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUA3fC51431368
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:14:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=; b=TBVdu0SjaERCjUos
	BRjc3OYxUOlhGEiyBXC4Knm2WjwqVxcTPpTeK8qVSdmd/aMGs3OItCGGgY2UN96g
	g72UeTjv84PYS6JLxKAMYsxrhZOrDYVUZ5VlJvFNMFnYr5IX38JcDBvg8L1QJ2Ut
	9WbqhnrTWZ/gyTW9199grGBzZ+rGYlHUgKSg50D49RLkh7LJUCJdMUg82E8er7Nc
	liVtyGIN6MZQ/vV1HOYvWOcVGmAVbVV1SGhE8+tnsarfQUqPqX9C6HLN5AII4hoT
	d1T2/NAK0xHtX8ffJjDouRiqomis9Q9YK5y1ZK50EKI47GAXGkQNeyPIHiIypMrs
	HjeTKw==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j972drg13-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 12:14:44 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so9979591a12.2
        for <linux-remoteproc@vger.kernel.org>; Mon, 30 Nov 2026 04:14:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796040883; x=1796645683; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=;
        b=XxZZC5tvgjqmBawDAvBsdZcgb18m4Sh5/sobYoTrfPYJd45cR/HcXpBpfp7Xg0sXBx
         ylGT+LLB/mIlgaeMjPxhnSeuN+ksdV1mA7FAzanYWSwSHlgCn+wL5EhOQsdgoZc2ts1L
         9i5gv85hXJbucjq8faIlErcgEOwtoq5HYHVraNJ/4xITaLuisnM7uM/aaXMDsafJxAA1
         R3WbNmDHuHwQ9CDfWKPWZDEod1g+xTMOJ8GITpDDOPKfODNCm8cZsqcfDJkO2l53UjpX
         zsJGJfZtbmwskdZ0q0OO4BYKVpSm7UUF3s/kgJ7EXKyPr1HEcsbAv8/EPARzgNgJI8RP
         iRoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040883; x=1796645683;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gqLFruhEM/tbmHA3/rYKUNpkmnssSMUsvfSXLg6/Lh0=;
        b=cWimrFgptlZKrqhRuVnoG/dk9sTRF0TgsnpasU0qF+cG7jItAuMNAVYaMsRoL50Brv
         wn7KdoyX72BlNPkKkH4W+orC1YOzcI3h3ETFFPBxEWMJGejmyC0O8kKyu4WDxm6qKm04
         KgnvbzqassUtqv8GOzO/mLKevaJkFY+H4RSncV94Kv/bHUXQB1hzrwHJjRU/NtgSQKSS
         /4mVHacqpmZSEfPv38MxH7qoB9YEykzhfc/5erN6iXHao4fOV3mPtsS5d5ZRmpidMqR7
         fLkiJ3Slp4jfnsV+RKnLO8OhOY4+qEWhktJfMFxEMzNGJcHgDcDXVjR9i7TrV9F5EM1/
         Sr1A==
X-Forwarded-Encrypted: i=1; AL+hErGaGrupVThO6QysBv4rzNzMshWbK5xGh24Xb5ebHEYbP2gft14QWJeoburqFXqrHGP11oIh+WHMZq0aJZhTvj0G@vger.kernel.org
X-Gm-Message-State: APuU4Z+aX+7BQ9C6KSOJFApuJYPrIjecsj9C6bMQlNgzEMPf1ZGbbgwE
	Ef6P50GMKrhDzAw3jtbCEUpyq4v//geB+HnrNxMbF8iQADqRqwiOIH3f4+AYokEglkHyPV/3K8v
	RelCJD2hF3N/duL1XFU0QSh65dw1668hIE+mbJ4kjvN/wFy07iw8hlCHq/NN9cWZqft3Mwa+5
X-Gm-Gg: AZFdTZeui8+mDKmgFKG/D6noqJwdA0cltCk78jwtBbE7xmdodHYnN9PyAUIo/TLOtz5
	O3OGB6xRa7JuS4RxZXqAJZ5zxbJle3zgpt+py+Bksp4uXWdS84LikD6n5jAY3BexmBiXgovymij
	WYpy2DIYFkCQcK/N5zaP5v+IlEMml2DxIiHGh5mmRQnNVL0jvA9X2fBB5eeDDQW7p4TyceEQ+OP
	MXvs7r1ASH3TE5JOKUKvLNATdLVPEcazjzeKrCIK/obPzSw5B1jQ6S+9oH/nNjMtBHXxBod4via
	X1px6byGB0kuWwsIQf9nPmfzXfgcKePFDBo/dwyheL6oQ9JrcALYH0RJj/+AD2iqDOnx3AH85lD
	oNk4w7RnPLwjohGHnNPMcG/Wi7dQHcPZAcFF5eJT4pn9aBLZ5tEwiVeFQlLixLswgNbEoJ4tclb
	1YAffla3YQa5oBRhgrwB/GRkffnHuEzINAgNgpavZdJ16OXG2gfhG6untjyynBVRcd7prkKhfxm
	8Y=
X-Received: by 2002:a05:6a21:6e4a:b0:3f9:a1e0:a2cc with SMTP id adf61e73a8af0-40148dcb973mr36129822637.4.1796040883529;
        Mon, 30 Nov 2026 04:14:43 -0800 (PST)
X-Received: by 2002:a05:6a21:6e4a:b0:3f9:a1e0:a2cc with SMTP id adf61e73a8af0-40148dcb973mr36129789637.4.1796040883066;
        Mon, 30 Nov 2026 04:14:43 -0800 (PST)
Received: from [10.149.81.110] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde84cd5ed8sm14437785a12.10.2026.11.30.04.14.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 04:14:42 -0800 (PST)
Message-ID: <56138f89-6cc9-4fa3-9def-e8075ca72659@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 17:44:38 +0530
X-Mailing-List: linux-remoteproc@vger.kernel.org
List-Id: <linux-remoteproc.vger.kernel.org>
List-Post: <mailto:linux-remoteproc@vger.kernel.org>
List-Help: <mailto:linux-remoteproc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-remoteproc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-remoteproc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-remoteproc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] remoteproc: qcom: ssr: Check kstrdup_const() result in
 qcom_ssr_get_subsys()
To: andersson@kernel.org, mathieu.poirier@linaro.org,
        konrad.dybcio@oss.qualcomm.com, dmitry.baryshkov@oss.qualcomm.com
Cc: rishabhb@codeaurora.org, sidgup@codeaurora.org, elder@kernel.org,
        sibi.sankar@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-remoteproc@vger.kernel.org
References: <20261130121001.799528-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261130121001.799528-1-gopikrishna.garmidi@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: T-mjLS5S1EpEcPQQAY1GyMLxcC3iV4hD
X-Proofpoint-GUID: T-mjLS5S1EpEcPQQAY1GyMLxcC3iV4hD
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX/irFhnCNfSLH
 w+rATcPK1436r0JinsPqtSa/ni+RK40AADjRdWodbdiOzTHTcNl1PP/32inCMZah43IQAZ9HyJg
 XOmZyUl2Iq3445i5TgXFAlhXzhc29ppgTWAZq61fx4RLJ1axK9ucKUgv+7IBmwGhsAeIUf+lyFn
 ve7jWieHKnzhzbNDwaQttS834ynSRM1rlHwWqb1u+KvtC/VrvPaYWmgFkxB35nxA8Saelo1mC5p
 6KynaVoZF7RXOWuUhVRKxlGfhw5pNXNBeAJqW2SFo8seewtfOVlaY5KCAtmIKfN48HbD++8rDHO
 JvZjce1op9kVsnX1FKJU1VUzZ6fVm6MwGFT7zhZtwDHVSq5tdu+UzS+D2X4olRXqDag/LRfCfaR
 wUMILLegXmQ51oPKwo40YGxc1EW/wOlkcrqI7MY+El6RLP5i61RSx8u5aTN+jxdlPhSqOtPWDZd
 PiuH4nYedi+bHrsyXSg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0OCBTYWx0ZWRfX2EAcf87/2zaQ
 BtDnF5u7Vv4NJmJT4KSwUptp+ICrMSqq+1w6jEHrwtuvyQgDjVBuXMd+8Yz0Ay1Q9BzFxTwecKd
 8xHGULuQNbOH15hzTnLPNTyhXMxGJcM=
X-Authority-Analysis: v=2.4 cv=V5joQuni c=1 sm=1 tr=0 ts=6b0d68b4 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OEli1cGYk8QcaxtvCR0A:9 a=QEXdDO2ut3YA:10
 a=UzISIztuOb4A:10 a=QYH75iMubAgA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 suspectscore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300048

Hi,

Sorry for the noise, I accidentally sent this patch twice. The two
copies are identical, please ignore this one and review the other.

https://lore.kernel.org/all/559f6ec7-ec8c-4856-97a6-d52922321a86@oss.qualcomm.com/

Thanks,
Gopikrishna
