Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9155A606A31A
	for <qemu-trivial@archiver.kernel.org>; Tue,  1 Dec 2026 21:16:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B5BwClCI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=O97HykUS
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-trivial-bounces@nongnu.org>)
	id 1xYVD4-0005QZ-BP; Tue, 01 Dec 2026 16:16:23 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYVD1-0005PB-TJ
 for qemu-trivial@nongnu.org; Tue, 01 Dec 2026 16:16:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xYVD0-00014X-9r
 for qemu-trivial@nongnu.org; Tue, 01 Dec 2026 16:16:19 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B1J0nX22884656
 for <qemu-trivial@nongnu.org>; Tue, 1 Dec 2026 21:16:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 U/0F3TOXnK9V7hQiC9iIAoyXgua54ECljol1DCDDLpQ=; b=B5BwClCImz0N8mHY
 BuHJqdn+OzWuzG2YnvCz1Pp5ixDKlboRwwI4pEF4Rer4i8ZLPBvCofkDA15LhD4o
 gd+R5D11jBiZd2CVe/67GDIe7LYpK9EstB4RARCMmqrk7MWn94EOjI+v+qnnZqo8
 zd2x/p4u0T0yvK+/PA59aPcCNB4naGVX44DSl7YCJWsYr9a1Rl9N6mXaJxVv5byP
 ueyBCSMVpyGC2vxgT8qAKC5HwSuPMSdkTLWG98HaIehXTzWMyX9bmFn9eo0tjstN
 wZw+VOccrXaMBn9lNdU5oYEqCsEna2PPXgtLeQA/zX0PVGjfRLcMJs+JNIiXGJ7q
 3VuRiA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com
 [209.85.221.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3ax0nd1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-trivial@nongnu.org>; Tue, 01 Dec 2026 21:16:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id
 71dfb90a1353d-5ee30bf935eso2286550e0c.0
 for <qemu-trivial@nongnu.org>; Tue, 01 Dec 2026 13:16:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796159775; x=1796764575; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=U/0F3TOXnK9V7hQiC9iIAoyXgua54ECljol1DCDDLpQ=;
 b=O97HykUSvmrGrxOqQHSXqXpYfdj4jQPHnEz23QHYY1AY0KB9SLF8pubPErsOvCbx9F
 ITzlZxjKUY08mQB5yeecPdWr7kMH1wDdl+ze/LEn0kuSKfBecGWEVSRFUxoGDSAMdJmJ
 /E2VPlogPplnJKpAbeuJIRr6+tBP6m72Q/pTBNyPRK0J4J5EDe8HIcRPLe9nXwOp2nu2
 SvrJiJIV/pif431yvfFJZyUJItxfaPZhPdi4fpskq6oATxdU3xnOzQZVOehhobE5n24y
 PBUXOOZH2xXdQh+LKUE+ntZOPb/v/psMeZbobl3mHIlLjEIgDt1cBAyF5sgweObPzck6
 Nt+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796159775; x=1796764575;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=U/0F3TOXnK9V7hQiC9iIAoyXgua54ECljol1DCDDLpQ=;
 b=SEkQzlm3+YLrqlo63PD+dvSr9A2xXP3vtBOhGslsWq3bUC6rwuf7dPNbeMIsDFTRAV
 EZP1cp5MvhuqBUdDPIFDrRRblXeMgLer+rP793OT1R7Cw7Cj4yObrWuh2a6WTXwFxVN0
 xG6H7bo8Zw+P4bRMk2uDXTOUJ0GadiMWwi00pbEPB6qH7QyEL/kipQ8XM2KsLp0ERvrn
 lT6fowSorY4EsaogkYm+obWAvnqxCcd4AG+JfP3c6zVwHp75pNg5aSvXwatjVDXmu0Mo
 S4YWY8UjrruKd57x3EH9JMVNJK0snoKYtSgkoYoM/onUIh1wHC4gpghslo39eTUt0wf1
 ZXvA==
X-Gm-Message-State: APuU4Z+V50s6poIgwqRwhlTl9bo8R8s0R8hsAVG5Gu/ogHbXXKgLwskA
 +RNddMiD1x8gvRU7HoGvqLCbzn2z67yyfNXWgl983JeE3YUrlK48BFwAaW1NhuhEAwpK8M9k7zn
 /f984ri+FsD87HuW+LlNh74PRGHkf3wAhsQap+VjnFjUjPvREf05YVO4Fp781
X-Gm-Gg: AZFdTZfWR9S2R665V1xGOQXFI/FocaQ/n9q14IS7Hgob/5d0FnEfj0Dy8VJTgTHKbVk
 ynNMW2cigupu3PcVvK/M7rrWGns3sVzCpWD9SouTXeWwxO4Hw5yLyRNyEvXGyP5M6lJvISau4h1
 xd62fUN62el7ACJeKJig2wYLdyaoUsNv70kpvPSM2UljFQLCDx/3PQw7YbYAy2kVodaXMuynI+3
 +Blnf6mS8oFQ3xw86oSBun2cpIRY1VSNUPIRFoBiHRKWsVLruvuSxA+y2Y9lbFtg23Bwy8IrJvg
 uEtMDndYTFmhx5bPTzUUP62FbGCubOS0YyyVJbHgvNspt4qfFvUYNI6NAOyFHVscW8CdIv4pFez
 FvG6eFYrBGTzzvnVy9FgqVObw1VQpZd+YnQGhoFJqVQj3uNWXIon68AIX+S62ZK4LSQkqD7H45u
 EmSSYiKt8QI0mRWMuMvj+casdmAc6ZKA==
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id
 71dfb90a1353d-5ee8aeb7fcemr26209712e0c.5.1796159774572; 
 Tue, 01 Dec 2026 13:16:14 -0800 (PST)
X-Received: by 2002:a05:6122:792:b0:5c7:a9ee:dcfb with SMTP id
 71dfb90a1353d-5ee8aeb7fcemr26209660e0c.5.1796159774079; 
 Tue, 01 Dec 2026 13:16:14 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb8538b2c5sm1010210535e9.5.2026.12.01.13.16.13
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 01 Dec 2026 13:16:13 -0800 (PST)
Message-ID: <4e6d19d2-4d7e-45c4-9d2e-7dc517ea59cf@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 22:16:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] hw/tricore/tricore_testdevice: Drop empty legacy reset
 handler
Content-Language: en-US
To: =?UTF-8?Q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>,
 qemu-devel@nongnu.org
Cc: qemu-trivial@nongnu.org
References: <20261201-tricore-resettable-v1-1-784df2009941@gmail.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261201-tricore-resettable-v1-1-784df2009941@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4NCBTYWx0ZWRfXw13WsCNxqYMU
 hOTgR4E6ZRQNweDhhBncj6kUPNNHphsIuZx2OuDpY/rXaaop/667rVzvrggirbmAyllp7jvrfKx
 UkoyJEYJHp2H3PSAX6Rsq0kZlxg50sE=
X-Authority-Analysis: v=2.4 cv=J5s/fwnS c=1 sm=1 tr=0 ts=6b0f391f cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=69wJf7TsAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=XD7yVLdPMpWraOa8Un9W:22
 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-GUID: Jp8eZNP3HYqUbUnXQmfxmriUf3IKEuFK
X-Proofpoint-ORIG-GUID: Jp8eZNP3HYqUbUnXQmfxmriUf3IKEuFK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4NCBTYWx0ZWRfX6+GVMVVOcxKY
 oLdEa9ZbhAlg5HO2d9G3z2EqBtqpORnmRPPtkn5t5T9DmUVrFoOqRLYh3kEE/+76Iy2a0rW5Etl
 VewlNvcU6JSJ09MOMtd8e3dXY19idS0T6XuRktpdfwI64nXGDTcbZsLSibBPQCYJ4MZPfKEl0B+
 zEWCsMCkBNMjtGE49Dxvu7nMBlvBi+yWD/19lHusr5UWEiqa8ibg00XWWLRLqwFAWGlE1BUMv4o
 7FZI+LY+d7EKW+dBNt2JDbWmVji90ScjeYQXJkH9dtmUOZsJtzI8L9oBJFlw7zrBpGB00z4lTT/
 SjTLqPNTIi3LrBTMkyS+imVVj+BDy849BzxEwfXcBm9Ris6Os+RPpo0x0IjCw2R5NdEJzzVuEAa
 /sVTzrojUsfSc+HO2Ijv9k5eJUHz8UrFKWkPNbgxhaKNbkgGaLab2WGxm1OG2Mz2lpkOH4wb9hy
 kEEWxXAk42pKZsEtzCg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 spamscore=0 clxscore=1015 bulkscore=0
 malwarescore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010084
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-trivial@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: <qemu-trivial.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-trivial>
List-Post: <mailto:qemu-trivial@nongnu.org>
List-Help: <mailto:qemu-trivial-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-trivial>,
 <mailto:qemu-trivial-request@nongnu.org?subject=subscribe>
Sender: qemu-trivial-bounces+qemu-trivial=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 1/12/26 17:06, Oscar Alejandro SÃ¡nchez Lucero wrote:
> tricore_testdevice_reset() is an empty no-op and TYPE_TRICORE_TESTDEVICE
> inherits directly from TYPE_SYS_BUS_DEVICE which does not implement a
> reset method. Remove the empty callback, its legacy reset registration,
> and the now-empty class_init function.
> 
> Cc: qemu-trivial@nongnu.org
> Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
> ---
>   hw/tricore/tricore_testdevice.c | 12 ------------
>   1 file changed, 12 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

